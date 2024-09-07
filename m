From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Sat, 07 Sep 2024 11:40:28 +0000
Message-ID: <339787.rc1748058452@nixpkgs.nixlore.dev>
In-Reply-To: <339787.rc1748008502@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.rc1748008502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1748058452
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3200,9 +3200,7 @@
>      github = "cageyv";
>      githubId = 51059484;
>      name = "Vladmir Samoylov";
> -    keys = [
> -      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
> -    ];
> +    keys = [ { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; } ];

This is the work of nixfmt and anyone that adds themselves to the contributors list may end up in this same situation (by running nixfmt after adding themselves) if I end up undoing this change
