From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Tue, 12 Mar 2024 16:01:25 +0000
Message-ID: <295279.rc1521738407@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1521407642@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1521407642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1521738407
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> -      options = eval.options;
> +  ## optionsCommonMark
> +
> +  Documentation in markdown text format.
> +
> +  ## optionsJSON
> +
> +  JSON format suitable for further automated processing.

Not a big fan of json schema because its verbose. I'll add a minimal json example here
