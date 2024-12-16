From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/biboumi + biboumi: fixup module + make optional libraries optional
Date: Mon, 16 Dec 2024 15:33:45 +0000
Message-ID: <365342.rc1887033232@nixpkgs.nixlore.dev>
In-Reply-To: <365342.rc1886698289@nixpkgs.nixlore.dev>
References: <365342@nixpkgs.nixlore.dev> <365342.rc1886698289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365342#discussion_r1887033232
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
> @@ -22,9 +22,12 @@ in
>      services.biboumi = {
>        enable = lib.mkEnableOption "the Biboumi XMPP gateway to IRC";
>  
> +      package = lib.mkPackageOption pkgs "biboumi" { };

Good call! I will look at this when I am available again.
