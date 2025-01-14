From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Tue, 14 Jan 2025 08:36:31 +0000
Message-ID: <373562.rc1914434436@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1914408392@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1914408392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1914434436
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -212,6 +212,8 @@
>    [v1.7.0](https://github.com/jtroo/kanata/releases/tag/v1.7.0)
>    for more information.
>  
> +- `ags` was updated to v2, which is brand new project with different goals. If you still need v1, use `ags_1`.

Perhaps v2 could be exposed as `ags-cli` and leave `ags` to v1

EDIT: I like this idea more than a breaking change
