From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma6: mark dolphin + spectacle as optional packages & reorganize dependencies
Date: Mon, 13 May 2024 11:55:26 +0000
Message-ID: <309127.rc1598347564@nixpkgs.nixlore.dev>
In-Reply-To: <309127.patch.d9443cb26b58@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev> <309127.patch.d9443cb26b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127#discussion_r1598347564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -75,6 +73,9 @@ in {
>          kiconthemes # provides Qt plugins
>          kimageformats # provides Qt plugins
>          kio # provides helper service + a bunch of other stuff
> +        kio-admin # managing files as admin
> +        kio-extras # stuff for MTP, AFC, etc
> +        kio-fuse # fuse interaction

Very vague.
