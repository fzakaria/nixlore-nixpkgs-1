From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Thu, 20 Mar 2025 01:24:55 +0000
Message-ID: <383092.rc2004602348@nixpkgs.nixlore.dev>
In-Reply-To: <383092.patch.51e6b12df39f@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev> <383092.patch.51e6b12df39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#discussion_r2004602348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -507,6 +507,8 @@
>  
>  - `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
>  
> +- `luakit` has been updated to 2.4.0. If you use any website which uses IndexedDB or local storage and wish to retain the saved information, [some manual intervention may be required](https://luakit.github.io/news/luakit-2.4.0.html)

This is not very actionable. Probably almost no one knows if they use those techs or not. We should rather mention the directories which should be moved.
