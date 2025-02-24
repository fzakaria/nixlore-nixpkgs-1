From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: Fix compiling on LLVM 19
Date: Mon, 24 Feb 2025 05:59:21 +0000
Message-ID: <384435.rc1967072481@nixpkgs.nixlore.dev>
In-Reply-To: <384435.patch.23baba69f6dc@nixpkgs.nixlore.dev>
References: <384435@nixpkgs.nixlore.dev> <384435.patch.23baba69f6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384435#discussion_r1967072481
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitHub,
>    boost,
>    cmake,
> +  fetchpatch,

```suggestion
```
