From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Mon, 28 Apr 2025 06:31:15 +0000
Message-ID: <402425.rc2062970680@nixpkgs.nixlore.dev>
In-Reply-To: <402425.r2798086936@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev> <402425.r2798086936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2062970680
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-cli/package.nix b/pkgs/by-name/go/goframe-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-o42G1dsz/WM1uI5kIsSZmLaBy9kHl4ZvT73KkB+hf7Y=";
> +  };
> +
> +  subPackages = [ "." ];
> +  modRoot = "cmd/gf";
> +
> +  vendorHash = null;

I don't see a `vendor` directory in the upstream repository. Are you sure this compiles when set to `null`?
