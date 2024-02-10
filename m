From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: add desktop item
Date: Sat, 10 Feb 2024 21:06:14 +0000
Message-ID: <287037.rc1485281554@nixpkgs.nixlore.dev>
In-Reply-To: <287037.patch.73145ca8948a@nixpkgs.nixlore.dev>
References: <287037@nixpkgs.nixlore.dev> <287037.patch.73145ca8948a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287037#discussion_r1485281554
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
> @@ -14,12 +14,31 @@ stdenv.mkDerivation rec {
> [...]
> +      exec = "putty";
> +      icon = "putty";
> +      desktopName = "PuTTY";
> +      comment = "Connect to an SSH server with PuTTY";
> +      categories = [ "GTK" "Network" ];
> +    })
> +    (makeDesktopItem {
> +      name = "PuTTY Terminale Emulator";

typo?
```suggestion
      name = "PuTTY Terminal Emulator";
```
