From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document editorconfig and nixfmt, remove manual rules
Date: Thu, 25 Jul 2024 22:44:41 +0000
Message-ID: <330030.rc1692233288@nixpkgs.nixlore.dev>
In-Reply-To: <330030.rc1692230374@nixpkgs.nixlore.dev>
References: <330030@nixpkgs.nixlore.dev> <330030.rc1692230374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330030#discussion_r1692233288
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -557,138 +557,11 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> -  ```nix
> -  { arg1, arg2, arg3
> -  , arg4
> -  # Some comment...
> -  ,  argN
> -  }: { }
> -  ```
> +- New files must be formatted by entering the `nix-shell` from the repository root and running `nixfmt`.

The check is for new and already-formatted files, not all edited files.

But it's probably more confusing to say "already-formatted" as you have to explain how to check that in turn... and that ratchet will eventually tighten anyway
