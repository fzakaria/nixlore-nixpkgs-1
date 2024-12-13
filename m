From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewatch: init at 1.0.9
Date: Fri, 13 Dec 2024 18:29:12 +0000
Message-ID: <364886.rc1884329225@nixpkgs.nixlore.dev>
In-Reply-To: <364886@nixpkgs.nixlore.dev>
References: <364886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364886#discussion_r1884329225
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rescript/rewatch/default.nix b/pkgs/development/tools/rescript/rewatch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rewatch";
> +  version = "1.0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "rescript-lang";
> +    repo = "rewatch";
> +    rev = "v${version}";

Done & I have been added to top-level.
