From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntfy-sh: add secret file support
Date: Sat, 30 Nov 2024 04:33:33 +0000
Message-ID: <358260.rc1864079815@nixpkgs.nixlore.dev>
In-Reply-To: <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev> <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260#discussion_r1864079815
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -1,13 +1,13 @@
> [...]
> -
>    settingsFormat = pkgs.formats.yaml { };
>  in
>  
>  {
>    options.services.ntfy-sh = {
> -    enable = lib.mkEnableOption "[ntfy-sh](https://ntfy.sh), a push notification service";
> +    enable = lib.mkEnableOption "ntfy-sh, a push notification service";

We support markdown. This is valid syntax. Why remove this?
