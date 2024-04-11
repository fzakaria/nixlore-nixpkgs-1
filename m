From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: init at 4.1
Date: Thu, 11 Apr 2024 05:56:44 +0000
Message-ID: <291473.rc1560468776@nixpkgs.nixlore.dev>
In-Reply-To: <291473.rc1560466765@nixpkgs.nixlore.dev>
References: <291473@nixpkgs.nixlore.dev> <291473.rc1560466765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291473#discussion_r1560468776
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, stdenv
> +, fetchFromBitbucket
> +, asciidoc
> +}:
> +
> +stdenv.mkDerivation rec {

That's not necessary, at least now. I'd like to see it being a standard after the derivation fixed point is done.
