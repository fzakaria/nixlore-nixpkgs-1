From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: 0.1.2504301751 -> 0.2.0 (rust version)
Date: Thu, 19 Jun 2025 19:26:53 +0000
Message-ID: <418238.rc2157556210@nixpkgs.nixlore.dev>
In-Reply-To: <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
References: <418238@nixpkgs.nixlore.dev> <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418238#discussion_r2157556210
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,80 +1,55 @@
> [...]
> -    owner = "openai";
> -    repo = "codex";
> -    rev = "463a230991393c7b39f2543a9766e6133ef65393";
> -    hash = "sha256-CSd5e6BsGEigENjPu6R6s+QhZRLQ2CTmI5XBI9mPkmA=";
> -  };
> +      owner = "openai";
> +      repo = "codex";
> +      rev = "rust-v${version}";

```suggestion
      tag = "rust-v${version}";
```
