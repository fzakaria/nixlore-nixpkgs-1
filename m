From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tex-fmt: init at 0.1.0
Date: Sun, 28 Apr 2024 14:56:27 +0000
Message-ID: <307295.rc1582196945@nixpkgs.nixlore.dev>
In-Reply-To: <307295.rc1582162139@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev> <307295.rc1582162139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295#discussion_r1582196945
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tex-fmt";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wgunderwood";
> +    repo = "tex-fmt";
> +    rev = "v${version}";

> Update scripts sometimes get confused by this

Is this needed? Usually we only require this when the upstream uses a confusing tag system.

Further, it should be considered a bug on the update scripts.
