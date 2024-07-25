From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document editorconfig and nixfmt, remove manual rules
Date: Thu, 25 Jul 2024 22:49:39 +0000
Message-ID: <330030.rc1692237891@nixpkgs.nixlore.dev>
In-Reply-To: <330030.rc1692230374@nixpkgs.nixlore.dev>
References: <330030@nixpkgs.nixlore.dev> <330030.rc1692230374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330030#discussion_r1692237891
X-GitHub-Login: infinisil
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

As @eclairevoyant also said, it's not all edited ones, see https://github.com/NixOS/nixpkgs/pull/326407 for more context :)

I'd say it's okay to just say "New files" here, for now leaving it undefined how existing files should be formatted. Once we enforce it for all files (probably in like 2 months or so), we can change this to "All files".

Edit: Oh we're fast with replies, didn't see your replies in advance!
