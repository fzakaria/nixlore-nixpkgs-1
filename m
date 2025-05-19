From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Mon, 19 May 2025 22:21:55 +0000
Message-ID: <405658.rc2096559221@nixpkgs.nixlore.dev>
In-Reply-To: <405658.rc2096550510@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.rc2096550510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2096559221
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -17,6 +17,28 @@ There's also [a convenient development daemon](https://nixos.org/manual/nixpkgs/
> [...]
> +Make sure that your local files aren't added to Git history by adding the following lines to `.git/info/exclude` at the root of the Nixpkgs repository:
> +
> +```
> +/**/.envrc
> +/**/.direnv
> +```
> +
> +You might want to also use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#devmode) while editing the manual.

Fair point. But it doesn't exist as such yet until #405649 is merged, which I'll come back to only after adding some nixos-render-docs-redirect documentation first!
