From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lprobe: init at 0.1.3
Date: Thu, 29 Aug 2024 06:54:14 +0000
Message-ID: <337174.rc1735665168@nixpkgs.nixlore.dev>
In-Reply-To: <337174.patch.3524ada1634a@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev> <337174.patch.3524ada1634a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174#discussion_r1735665168
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3177,6 +3177,15 @@
> [...]
> +    email = "pingme@cageyv.dev";
> +    github = "cageyv";
> +    githubId = 51059484;
> +    name = "Vladmir Samoylov";
> +    keys = [
> +      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
> +    ];
> +  };

This needs to be in a separate commit as per Nixpkgs convention, i.e. `maintainers: add cageyv`
