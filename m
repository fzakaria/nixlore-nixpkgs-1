From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] osu-lazer{,-bin}: 2024.1009.1 -> 2024.1115.3
Date: Fri, 15 Nov 2024 14:18:24 +0000
Message-ID: <356157.c2478998536@nixpkgs.nixlore.dev>
In-Reply-To: <356157@nixpkgs.nixlore.dev>
References: <356157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356157#issuecomment-2478998536
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osu-lazer-bin` fails:

> osu.AppImage> trying https://github.com/ppy/osu/releases/download/2024.1115.1/osu.AppImage
osu.AppImage>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
osu.AppImage>                                  Dload  Upload   Total   Spent    Left  Speed
osu.AppImage>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
osu.AppImage> curl: (22) The requested URL returned error: 404
osu.AppImage> error: cannot download osu.AppImage from any mirror


There's no AppImage in the release, maybe after the last release they got fed up with it and are no longer distributing it?

Also I'm curious how is `osu-lazer` running with `SDL3` already. From the logs I see "SDL3 Initialized" and we have `ppy.SDL3-CS` nuget package, but there's only an `SDL2` package in `package.nix`.
