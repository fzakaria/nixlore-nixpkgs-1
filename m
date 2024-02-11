From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sun, 11 Feb 2024 22:25:54 +0000
Message-ID: <278454.rc1485677087@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1485677087
X-GitHub-Login: SuperSandro2000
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

This should be in the unstable-XXXX-XX-XX where the X's are the date
