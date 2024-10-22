From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 22 Oct 2024 04:02:28 +0000
Message-ID: <342365.rc1809822518@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1809636413@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1809636413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809822518
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +      url = "https://github.com/ProjectIgnis/edopro-assets/releases/download/${deps.edopro-version}/ProjectIgnis-EDOPro-${deps.edopro-version}-linux.tar.gz";
> +      sha256 = deps.assets-hash;
> +    };
> +  };
> +
> +  irrlicht-edopro = stdenv.mkDerivation {
> +    pname = "irrlicht-edopro";
> +    version = "1.9-custom";

Like is stated in the update script, irrlicht has no update structure. It's released as a rolling release, which is why I try to exit the update script before updating hashes.
