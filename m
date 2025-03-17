From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addr-book-combine: init at 0-unstable-2022-12-14
Date: Mon, 17 Mar 2025 11:04:08 +0000
Message-ID: <364890.rc1998497402@nixpkgs.nixlore.dev>
In-Reply-To: <364890.rc1966059457@nixpkgs.nixlore.dev>
References: <364890@nixpkgs.nixlore.dev> <364890.rc1966059457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364890#discussion_r1998497402
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/addr-book-combine/package.nix b/pkgs/by-name/ad/addr-book-combine/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "~jcc";
> +    repo = "addr-book-combine";
> +    rev = "11696f4726b981c774ad1d4858f1a935ac71e9ac";
> +    hash = "sha256-SENur3p5LxMNnjo/+qiVdrEs+i+rI1PT1wYYdLLqWrg=";
> +  };
> +
> +  vendorHash = null;
> +

I now added `unstableGitUpdater`, which seems to work
