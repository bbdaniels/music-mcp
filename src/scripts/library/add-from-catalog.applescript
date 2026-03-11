on run argv
    try
        if length of argv is 0 then
            return "Error: Search query required"
        end if

        set searchQuery to item 1 of argv

        tell application "Music"
            if not running then
                launch
                delay 2
            end if

            -- Search the Apple Music catalog using URL scheme
            set searchURL to "itmss://music.apple.com/search?term=" & (do shell script "python3 -c \"import urllib.parse; print(urllib.parse.quote('" & searchQuery & "'))\"")
            open location searchURL

            delay 3 -- Wait for search results to load
        end tell

        -- Use System Events to interact with the UI
        tell application "System Events"
            tell process "Music"
                -- Try to find and click the first "Add" button
                -- This is fragile but may work
                delay 1

                -- Press Tab to navigate to first result, then use context menu
                key code 48 -- Tab
                delay 0.3
                key code 48 -- Tab again
                delay 0.3

                -- Right-click for context menu (Ctrl+Click)
                key code 36 using control down
                delay 0.5

                -- Look for "Add to Library" in the menu
                keystroke "Add to Library"
                delay 0.3
                key code 36 -- Return
            end tell
        end tell

        return "Attempted to add track for: " & searchQuery

    on error errMsg number errNum
        return "Error " & errNum & ": " & errMsg
    end try
end run
