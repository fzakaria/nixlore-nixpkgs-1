From: "hcwf" <hcwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synology-drive-client: libdbus-1.so.3 error
Date: Wed, 22 Apr 2026 17:26:39 +0000
Message-ID: <408444.c4298562593@nixpkgs.nixlore.dev>
In-Reply-To: <408444@nixpkgs.nixlore.dev>
References: <408444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408444#issuecomment-4298562593
X-GitHub-Login: hcwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running into this issue as well.

Running `synology-drive` gives me the following output:
`Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
QApplication: invalid style override passed, ignoring it.
    Available styles: Windows, Fusion
debug.message: Cannot find path by key "user_cloud_station_app_path"
debug.message: Cannot find path by key "user_cloud_station_data_path"
debug.message: Cannot find path by key "user_cloud_station_working_dir_path"
debug.message: Cannot find path by key "user_cloud_station_drive_ui_path"`

If I run it with style overrides it fails anyway.

At the beginning I got an error message akin to the one the OP describes, but I tinkered around and now it doesn't appear anymore, just fails to run.
