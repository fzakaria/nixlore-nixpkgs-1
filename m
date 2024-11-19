From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: add highlight for the Darwin changes
Date: Tue, 19 Nov 2024 13:22:47 +0000
Message-ID: <356689.rc1848360229@nixpkgs.nixlore.dev>
In-Reply-To: <356689.rc1848279765@nixpkgs.nixlore.dev>
References: <356689@nixpkgs.nixlore.dev> <356689.rc1848279765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356689#discussion_r1848360229
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,6 +13,16 @@
>      [2.24](https://nix.dev/manual/nix/latest/release-notes/rl-2.24).
>    Notable changes include improvements to Git fetching, documentation comment support in `nix-repl> :doc`, as well as many quality of life additions.
>  
> +- There have been significant changes and improvements to macOS support.

An argument could be made that making the toolchain behave more like a native toolchain is an improvement in its own right separate from the addition of the extra SDKs.
