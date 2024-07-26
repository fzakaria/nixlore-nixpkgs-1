From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document editorconfig and nixfmt, remove manual rules
Date: Fri, 26 Jul 2024 04:58:43 +0000
Message-ID: <330030.rc1692513410@nixpkgs.nixlore.dev>
In-Reply-To: <330030.rc1692230374@nixpkgs.nixlore.dev>
References: <330030@nixpkgs.nixlore.dev> <330030.rc1692230374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330030#discussion_r1692513410
X-GitHub-Login: JohnRTitor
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

Just so we are clear, `nixfmt` in the `nix-shell` is from the `nixfmt-rfc-style` package, right?
