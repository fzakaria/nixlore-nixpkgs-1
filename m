From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:32:18 +0000
Message-ID: <325630.rc1734333264@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675560081@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1734333264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  openssl,
> +  stdenv,
> +}:
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "shark";
> +    version = "4.1.0";

> You might call this Shark 4.1.0, however, we will not do official Shark releases anymore.

Not sure what they are trying to achieve but it is stupid. Reminds me of opencore software which doesn't want you that you use their code but they need to publish it because of the license.

Then we must use the unstable format. https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
