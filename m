From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 15:38:08 +0000
Message-ID: <296127.rc1528798753@nixpkgs.nixlore.dev>
In-Reply-To: <296127.r1943438782@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.r1943438782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528798753
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +, fetchurl
> +, makeWrapper
> +, dpkg
> +, electron
> +}
> +:
> +stdenv.mkDerivation rec {
> +  pname = "proton-mail";

We should consider calling it the same as other distros: https://repology.org/project/protonmail-desktop/versions
