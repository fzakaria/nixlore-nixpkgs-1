From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Mon, 12 Feb 2024 10:02:30 +0000
Message-ID: <278454.rc1485956938@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1485677087@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1485677087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1485956938
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    packageOverrides = self: super: {
> +      pydantic = self.pydantic_1;
> +    };
> +  };
> +
> +  crfpp = stdenv.mkDerivation {
> +    pname = "mealie-crfpp";
> +    version = "master";

I'm sorry I don't understand, I should add `crfpp` to the whole nixpkgs packages ?
It's something fairly unmaintained, and here forked specifically for `mealie`, I don't really know if that's a wise choice
