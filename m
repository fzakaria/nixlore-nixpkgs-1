From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 23:11:47 +0000
Message-ID: <326383.rc1694355676@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694318404@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694318404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694355676
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +
> +echo @unchanged@
> +/nix/store/566f5isbvw014h7knmzmxa5l6hshx43k-hello-2.12.1/bin/hello --greeting goodbye
> +```
> +
> +## `pkgs.substituteAllFiles` {#pkgs-substituteallfiles}
> +
> +Like `pkgs.substituteAll`, `pkgs.substituteAllFiles` is a wrapper around [the `substituteAll`

Yes, I would recommend that readers read it first. Should I make that explicit? Also, above you suggested that I remove the analogous sentence entirely (as an "implementation detail") -- perhaps I should just remove it here as well?
