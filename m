From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 18:43:24 +0000
Message-ID: <380691.c2660029957@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2660029957
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can no longer update by plugin name

Easy fix, it's just that I don't want another huge commit in this PR (removing all `https://github.com` from the input file)

> Doesn't update tree-sitter-grammars anymore
>
> The only one that really hurts is the tree-sitter update imo

As I said, I will rewrite treesitter updater to nupd as well
