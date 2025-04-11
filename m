From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_33-bin: mark as insecure because it's EOL, electron-source.electron_33: remove as it's EOL
Date: Fri, 11 Apr 2025 15:08:45 +0000
Message-ID: <397918.rc2039736442@nixpkgs.nixlore.dev>
In-Reply-To: <397918.rc2039500970@nixpkgs.nixlore.dev>
References: <397918@nixpkgs.nixlore.dev> <397918.rc2039500970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397918#discussion_r2039736442
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -505,7 +505,7 @@ let
>            revert = true;
>          })
>        ]
> -      ++ lib.optionals (chromiumVersionAtLeast "131" && stdenv.hostPlatform.isAarch64) [
> +      ++ lib.optionals (chromiumVersionAtLeast "132" && stdenv.hostPlatform.isAarch64) [

Additionally, I could add a comment like:
>TODO remove once electron_34 is EOL

Is that better?
