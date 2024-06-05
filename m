From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 07:46:44 +0000
Message-ID: <289690.rc1627178333@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623432923@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623432923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1627178333
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/default.nix b/pkgs/development/tools/misc/texinfo/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +      procps
> +      meta
> +      interactive
> +      ;
> +  };
> +in
> +{
> +  texinfo_4_13 = stdenv.mkDerivation (finalAttrs: {

I think the `texinfo-4.13` files was re-created when I rebased this PRs branch onto staging again… I'll have another go at this PR and will delete the file from git in the process
