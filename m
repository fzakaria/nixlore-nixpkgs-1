From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.memo: init at 0-unstable-2023-10-31
Date: Sun, 11 Feb 2024 18:39:31 +0000
Message-ID: <288105.rc1485643306@nixpkgs.nixlore.dev>
In-Reply-To: <288105.patch.b76dcf4604fa@nixpkgs.nixlore.dev>
References: <288105@nixpkgs.nixlore.dev> <288105.patch.b76dcf4604fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288105#discussion_r1485643306
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/memo.nix b/pkgs/applications/video/mpv/scripts/memo.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/mpv/scripts
> +    cp -r memo.lua $out/share/mpv/scripts
> +  '';
> +
> +  meta = with lib; {
> +    description = "A recent files menu for mpv.";

```suggestion
    description = "A recent files menu for mpv";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
