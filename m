From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca Slicer: Crash after launch
Date: Tue, 23 Apr 2024 16:59:52 +0000
Message-ID: <298252.c2072932123@nixpkgs.nixlore.dev>
In-Reply-To: <298252@nixpkgs.nixlore.dev>
References: <298252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298252#issuecomment-2072932123
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to launch for me on latest unstable. I only get a black screen and then crash. Here are the complete logs

```
~/.config ......................................................................................................................................................................................................................................................................................................................................................................................
[18:57:17] ❯ orca-slicer
[2024-04-23 18:57:22.344016] [0x00007fcdd23e2140] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.109: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.110: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.111: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.112: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.113: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.114: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.115: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.116: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.117: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.118: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.274: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.278: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.278: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.279: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.285: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.286: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.286: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.377: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.377: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.377: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.377: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.386: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.386: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.386: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.386: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.390: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.390: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.390: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.390: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.398: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.398: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.398: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.398: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.405: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.405: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.405: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.405: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.412: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.412: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.412: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.412: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.419: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.419: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.419: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.419: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.425: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.425: gtk_widget_set_size_request: assertion 'width >= -1' failed

** (orca-slicer:39733): CRITICAL **: 18:57:23.461: Cannot register URI scheme wxfs more than once

** (orca-slicer:39733): CRITICAL **: 18:57:23.461: Cannot register URI scheme memory more than once

** (orca-slicer:39733): CRITICAL **: 18:57:23.586: Cannot register URI scheme wxfs more than once

** (orca-slicer:39733): CRITICAL **: 18:57:23.586: Cannot register URI scheme memory more than once

** (orca-slicer:39733): CRITICAL **: 18:57:23.596: Cannot register URI scheme wxfs more than once

** (orca-slicer:39733): CRITICAL **: 18:57:23.596: Cannot register URI scheme memory more than once

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_window_resize: assertion 'width > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.625: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.678: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.678: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.680: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.680: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.682: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.683: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.685: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.685: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.690: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.690: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.807: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.807: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.809: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.809: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.811: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.811: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.813: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.813: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.815: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:23.816: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.037: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.037: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.040: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.040: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.047: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.048: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.048: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.050: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.050: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.050: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.076: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.078: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.096: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.096: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.096: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.097: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.097: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.097: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.097: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.097: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.102: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.110: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.110: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.110: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.111: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.122: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.123: gtk_window_resize: assertion 'height > 0' failed
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
DRI driver not from this Mesa build ('23.1.9' vs '24.0.5')
failed to bind extensions
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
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

(orca-slicer:39733): Gtk-CRITICAL **: 18:57:24.375: gtk_widget_set_size_request: assertion 'width >= -1' failed
```
