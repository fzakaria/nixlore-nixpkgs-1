From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vivid: init module
Date: Tue, 24 Dec 2024 00:07:13 +0000
Message-ID: <345656.rc1896218182@nixpkgs.nixlore.dev>
In-Reply-To: <345656.rc1895484697@nixpkgs.nixlore.dev>
References: <345656@nixpkgs.nixlore.dev> <345656.rc1895484697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345656#discussion_r1896218182
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -147,6 +147,8 @@
>  - [chromadb](https://www.trychroma.com/), an open-source AI application
>    database. Batteries included. Available as [services.chromadb](options.html#opt-services.chromadb.enable).
>  
> +- [vivid](https://github.com/sharkdp/vivid), a generator for LS_COLOR. Available as [programs.vivid](#opt-programs.vivid.enable).

Nice catch! Thanks, fixed.
