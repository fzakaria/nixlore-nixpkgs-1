From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Tue, 12 Mar 2024 12:48:57 +0000
Message-ID: <295279.rc1521407367@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1521407367
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> -        ];
> -        modules = [];
> -      };
> -    in pkgs.nixosOptionsDoc {
> -      options = eval.options;
> +  ## optionsCommonMark
> +
> +  Documentation in markdown text format.

Markdown, capitalized, but preferably CommonMark, as Markdown is not a singular well-defined thing.
