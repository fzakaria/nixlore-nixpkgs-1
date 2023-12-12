From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking package regressions with electron 25
Date: Tue, 12 Dec 2023 16:38:09 +0000
Message-ID: <265125.c1852403449@nixpkgs.nixlore.dev>
In-Reply-To: <265125@nixpkgs.nixlore.dev>
References: <265125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265125#issuecomment-1852403449
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this related? (jitsi-meet-electron-2022.10.1 with electron-27.0.0)
```
$ nix run nixpkgs#jitsi-meet-electron 
Electron could not be found. No hard resets for you!
17:35:37.579 › APPIMAGE env is not defined, current application is not an AppImage

(electron:48250): dbind-WARNING **: 17:35:37.622: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
17:35:37.656 › checkForUpdatesAndNotify called, downloadPromise is null
(node:48250) electron: Failed to load URL: file:///home/user/build/index.html with error: ERR_FILE_NOT_FOUND
(Use `electron --trace-warnings ...` to show where the warning was created)
```
