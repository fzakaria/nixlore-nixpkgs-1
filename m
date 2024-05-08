From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac123: 0.0.12 -> 2.1.1, reformat, move to pkgs/by-name
Date: Wed, 08 May 2024 18:55:55 +0000
Message-ID: <310150.rc1594499891@nixpkgs.nixlore.dev>
In-Reply-To: <310150.rc1594498542@nixpkgs.nixlore.dev>
References: <310150@nixpkgs.nixlore.dev> <310150.rc1594498542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310150#discussion_r1594499891
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac123/package.nix b/pkgs/by-name/fl/flac123/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "flac123";
> +  version = "2.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "flac123";
> +    repo = "flac123";
> +    rev = "v2.1.1";

Yep. You're right! Give me a minute to amend it.

UPDATE: done. I'll check the release notes.
