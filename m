From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orca-slicer not starting
Date: Sun, 05 May 2024 16:38:54 +0000
Message-ID: <309310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309310
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to launch orca-slicer I just get a black application for 10 seconds and then it closes.

Here are the console outputs.
```
[18:33:08] ❯ orca-slicer
[2024-05-05 18:34:07.474801] [0x00007fb844ef8140] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.066: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.067: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.068: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.068: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.070: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.070: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.071: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.072: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.074: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.074: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.269: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.272: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.272: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.273: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.281: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.281: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.281: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.374: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.374: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.374: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.374: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.383: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.383: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.383: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.383: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.387: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.387: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.387: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.387: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.394: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.394: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.394: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.394: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.401: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.401: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.401: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.401: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.407: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.407: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.407: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.407: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.414: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.414: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.414: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.414: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.420: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.420: gtk_widget_set_size_request: assertion 'width >= -1' failed

** (orca-slicer:45087): CRITICAL **: 18:34:08.584: Cannot register URI scheme wxfs more than once

** (orca-slicer:45087): CRITICAL **: 18:34:08.584: Cannot register URI scheme memory more than once

** (orca-slicer:45087): CRITICAL **: 18:34:08.725: Cannot register URI scheme wxfs more than once

** (orca-slicer:45087): CRITICAL **: 18:34:08.725: Cannot register URI scheme memory more than once

** (orca-slicer:45087): CRITICAL **: 18:34:08.735: Cannot register URI scheme wxfs more than once

** (orca-slicer:45087): CRITICAL **: 18:34:08.735: Cannot register URI scheme memory more than once

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.749: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.761: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.762: gtk_window_resize: assertion 'width > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.762: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.830: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.830: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.833: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.833: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.836: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.836: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.838: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.839: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.842: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.842: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.961: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.961: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.963: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.963: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.965: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.965: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.967: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.967: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.969: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:08.969: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.176: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.176: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.179: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.179: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.187: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.188: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.188: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.189: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.189: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.189: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.216: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.218: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.235: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.235: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.235: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.236: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.237: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.237: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.237: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.237: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.242: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.250: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.250: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.250: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.251: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.261: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.262: gtk_window_resize: assertion 'height > 0' failed
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek

(orca-slicer:45087): Gtk-CRITICAL **: 18:34:09.529: gtk_widget_set_size_request: assertion 'width >= -1' failed
```
### Steps To Reproduce

Try to launch orca-slicer

### Expected behavior
Orca-slicer should launch without issues.

### Additional context
Running hp elitebook laptop with ryzen cpu and probably interated amd graphics.

### Notify maintainers

@zhaofengli
 @ovlach
 @pinpox

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 23.11 (Tapir), 23.11.20240422.b500489`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309310
