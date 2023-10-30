From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polyml: enable tests
Date: Mon, 30 Oct 2023 15:51:52 +0000
Message-ID: <264385.rc1376448381@nixpkgs.nixlore.dev>
In-Reply-To: <264385.patch.3e320a2ada9e@nixpkgs.nixlore.dev>
References: <264385@nixpkgs.nixlore.dev> <264385.patch.3e320a2ada9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264385#discussion_r1376448381
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -10,6 +10,13 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  src = fetchFromGitHub {
> +    owner = "polyml";
> +    repo = "polyml";
> +    rev = "v${version}";
> +    sha256 = "sha256-72wm8dt+Id59A5058mVE5P9TkXW5/LZRthZoxUustVA=";
> +  };
> +

To keep the diff minimal, I suggest this either gets moved back to where it was, or at least put this in a separate commit stating you've moved it.
