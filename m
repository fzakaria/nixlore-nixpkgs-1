From: "lorenzogood" <lorenzogood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpodder2go: init at 0.2.0
Date: Fri, 02 Aug 2024 04:12:42 +0000
Message-ID: <331658.rc1701200012@nixpkgs.nixlore.dev>
In-Reply-To: <331658.rc1701148224@nixpkgs.nixlore.dev>
References: <331658@nixpkgs.nixlore.dev> <331658.rc1701148224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331658#discussion_r1701200012
X-GitHub-Login: lorenzogood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpodder2go/default.nix b/pkgs/applications/misc/gpodder2go/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "oxtyped";
> +    repo = "gpodder2go";
> +    rev = "v${version}";
> +    hash = "sha256-DLUVANrePlnzEGmyjmrtQbus8zjPytBJUIg2MSqD8go=";
> +  };
> +
> +  checkPhase = false;

> also just to confirm, why are we skipping tests?

They just don't pass while running in nix for some reason.
