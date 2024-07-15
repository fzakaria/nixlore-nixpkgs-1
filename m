From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Mon, 15 Jul 2024 16:54:08 +0000
Message-ID: <323958.c2228965225@nixpkgs.nixlore.dev>
In-Reply-To: <323958@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#issuecomment-2228965225
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build at the moment.
```
┃        >
┃        > trying https://github.com/Future-Scholars/paperlib-bin/releases/download/release-electron-3.1.6/Paperlib_3.1.6.AppImage
┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
┃        >                                  Dload  Upload   Total   Spent    Left  Speed
┃        >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > error: cannot download Paperlib_3.1.6.AppImage from any mirror
┃        For full logs, run 'nix log /nix/store/y3yqsmfz4f6ny2d4k9ngrbnp64cwyl5w-Paperlib_3.1.6.AppImage.drv'.
┣━ Dependency Graph:
```
