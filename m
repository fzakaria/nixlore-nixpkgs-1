From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mochi: init at 1.18.7
Date: Sat, 01 Mar 2025 17:29:00 +0000
Message-ID: <386106.rc1976460064@nixpkgs.nixlore.dev>
In-Reply-To: <386106.patch.3b5a74d614d4@nixpkgs.nixlore.dev>
References: <386106@nixpkgs.nixlore.dev> <386106.patch.3b5a74d614d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386106#discussion_r1976460064
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  darwin = stdenvNoCC.mkDerivation {
> +    inherit pname version meta;
> +
> +    src = fetchzip {
> +      url = "https://mochi.cards/releases/Mochi-${version}.dmg";
> +      hash = "sha256-GFQR3rrGyhWwJ7wIKQuXhN3KTgYIMsbzJZsSmi6phcA=";

unstable url or just a bad hash?
