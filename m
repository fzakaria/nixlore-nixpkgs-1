From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haystack-ai: init at 2.2.3, remove farm-haystack
Date: Tue, 02 Jul 2024 14:39:14 +0000
Message-ID: <322625.rc1662663534@nixpkgs.nixlore.dev>
In-Reply-To: <322625.rc1657978497@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev> <322625.rc1657978497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625#discussion_r1662663534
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

Once again, the python module should not be listed in the nixos release notes, but in `pkgs/top-level/python-aliases.nix`. This is a leaf package, so there is no need to add it to the release notes.
I may have used the word "alias" incorrectly, but just throw an exception with the reason.
