From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 30 Apr 2025 01:37:23 +0000
Message-ID: <350375.rc2067717147@nixpkgs.nixlore.dev>
In-Reply-To: <350375.rc2062992786@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.rc2062992786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2067717147
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flashlabel-yxwl";
> +  version = "1.2.1";
> +
> +  src = fetchurl {
> +    url = "https://help.flashlabel.com/helpdesk/attachments/150080666194";

> This link was generated for another IP address. Try previous step again. 

So the best option here is to use `requireFile` and add a note requesting the user to download it. Look at other uses of requireFile across nixpkgs.
