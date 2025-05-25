From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Sun, 25 May 2025 20:12:34 +0000
Message-ID: <395991.rc2106296048@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2106287890@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2106287890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2106296048
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -33,4 +33,6 @@
>  
>  ### Additions and Improvements {#sec-nixpkgs-release-25.11-lib-additions-improvements}
>  
> -- Create the first release note entry in this section!
> +- Neovim Wrapper: Added support for the `vim.o.exrc` option, as well as the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.
> +

its good enough, especially because you made it shorter. It matches the format in the other document.
