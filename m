From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.webpack-dev-server: drop
Date: Thu, 05 Dec 2024 22:17:49 +0000
Message-ID: <362209.rc1872231954@nixpkgs.nixlore.dev>
In-Reply-To: <362209.rc1872228364@nixpkgs.nixlore.dev>
References: <362209@nixpkgs.nixlore.dev> <362209.rc1872228364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362209#discussion_r1872231954
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -46,6 +46,8 @@
>  
>  - `nodePackages.insect` has been removed, as it's deprecated by upstream. The suggested replacement is `numbat`.
>  
> +- `nodePackages.webpack-dev-server` has been removed, as it should be installed in projects that use it instead.

I've done this for other packages like `nodePackages.meshcommander` and `nodePackages.ganache`, so I think it's fine. Plus, it's a breaking change, so it should be in the release notes.
