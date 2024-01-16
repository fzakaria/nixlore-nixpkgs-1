From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 5.0-19870 -> 5.0-20347
Date: Tue, 16 Jan 2024 22:21:10 +0000
Message-ID: <279439.rc1454131512@nixpkgs.nixlore.dev>
In-Reply-To: <279439.rc1452980617@nixpkgs.nixlore.dev>
References: <279439@nixpkgs.nixlore.dev> <279439.rc1452980617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279439#discussion_r1454131512
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -57,21 +57,17 @@
> [...]
> +  version = "5.0-20347";
>  
>    src = fetchFromGitHub {
>      owner = "dolphin-emu";
>      repo = "dolphin";
> -    rev = "032c77b462a220016f23c5079e71bb23e0ad2adf";
> -    sha256 = "sha256-TgRattksYsMGcbfu4T5mCFO9BkkHRX0NswFxGwZWjEw=";
> +    rev = "dc0814ae4622313d513468bdc377ee9c031de199";

`nix-shell maintainers/scripts/update.nix --argstr package dolphin-emu` or check https://dolphin-emu.org/download/
