From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zf: format, update
Date: Sat, 07 Dec 2024 15:28:48 +0000
Message-ID: <349644.rc1874505215@nixpkgs.nixlore.dev>
In-Reply-To: <349644.rc1874223976@nixpkgs.nixlore.dev>
References: <349644@nixpkgs.nixlore.dev> <349644.rc1874223976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349644#discussion_r1874505215
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -69,6 +69,9 @@
>    add `vimPlugins.notmuch-vim` to your (Neo)vim configuration if you want the
>    vim plugin.
>  
> +- `zf` no longer does unicode normaliztion of the input and no longer supports terminal escape sequences in the `ZF_PROMPT` env variable.

I did have the link in the changelog but I like your wording better, tweaked it a little bit to have the correct version numbers/link though.
