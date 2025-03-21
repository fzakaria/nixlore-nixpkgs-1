From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.9 -> 0.11.2
Date: Fri, 21 Mar 2025 18:11:48 +0000
Message-ID: <391606.c2744109586@nixpkgs.nixlore.dev>
In-Reply-To: <391606@nixpkgs.nixlore.dev>
References: <391606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391606#issuecomment-2744109586
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0.11.2](https://github.com/alexpasmantier/television/releases/tag/0.11.2) has been released

Also note that 0.11 comes with breaking changes to the keybinds configuration, so you'll probably get an error like this

```
Caused by:
    TOML parse error at line 75, column 14
       |
    75 | [keybindings.Channel]
       |              ^^^^^^^
    unknown variant `Channel`, expected one of `GoToInputStart`, `go_to_input_start`, `GoToInputEnd`, `go_to_input_end`, `ToggleSelectionDown`, `toggle_selection_down`, `ToggleSelectionUp`, `toggle_selection_up`, `ConfirmSelection`, `confirm_selection`, `select_entry`, `SelectPassthrough`, `select_passthrough`, `SelectAndExit`, `select_and_exit`, `SelectNextEntry`, `select_next_entry`, `SelectPrevEntry`, `select_prev_entry`, `SelectNextPage`, `select_next_page`, `SelectPrevPage`, `select_prev_page`, `CopyEntryToClipboard`, `copy_entry_to_clipboard`, `ScrollPreviewUp`, `scroll_preview_up`, `ScrollPreviewDown`, `scroll_preview_down`, `ScrollPreviewHalfPageUp`, `scroll_preview_half_page_up`, `ScrollPreviewHalfPageDown`, `scroll_preview_half_page_down`, `Quit`, `quit`, `ToggleHelp`, `toggle_help`, `TogglePreview`, `toggle_preview`, `ToggleRemoteControl`, `toggle_remote_control`, `ToggleSendToChannel`, `toggle_send_to_channel`
```

See https://github.com/alexpasmantier/television/pull/404
