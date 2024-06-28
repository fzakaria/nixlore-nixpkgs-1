From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Fri, 28 Jun 2024 01:10:11 +0000
Message-ID: <322625.rc1657978497@nixpkgs.nixlore.dev>
In-Reply-To: <322625@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1657978497
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -25,6 +25,8 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> +- `farm-haystack` has been deprecated since it will no longer receive updates and users are advised to upgrade to `haystack-ai`.

We do not usually list the removal of packages, at least python packages, in the release notes.
Please add the alias to `pkgs/top-level/python-aliases.nix` instead.
