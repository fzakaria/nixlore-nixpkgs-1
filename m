From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deps: remove
Date: Wed, 10 Apr 2024 00:14:45 +0000
Message-ID: <302970.rc1558507471@nixpkgs.nixlore.dev>
In-Reply-To: <302970.patch.b910c3146838@nixpkgs.nixlore.dev>
References: <302970@nixpkgs.nixlore.dev> <302970.patch.b910c3146838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302970#discussion_r1558507471
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -151,6 +151,7 @@ mapAliases ({
>    cadence = throw "cadence has been removed from nixpkgs, as it was archived upstream"; # Added 2023-10-28
>    cask = emacs.pkgs.cask; # Added 2022-11-12
>    canonicalize-jars-hook = stripJavaArchivesHook; # Added 2024-03-17
> +  cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09

Should we mention the [alternatives](https://crates.io/crates/cargo-deps#alternatives) in the readme?
