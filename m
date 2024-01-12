From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pegasus: update unstable-2023-05-22 -> unstable-2023-12-05
Date: Fri, 12 Jan 2024 23:00:26 +0000
Message-ID: <277929.rc1450998733@nixpkgs.nixlore.dev>
In-Reply-To: <277929.patch.c36ba0e44954@nixpkgs.nixlore.dev>
References: <277929@nixpkgs.nixlore.dev> <277929.patch.c36ba0e44954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277929#discussion_r1450998733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -2,41 +2,37 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "mmatyas";
>      repo = "pegasus-frontend";
> -    rev = "6421d7a75d29a82ea06008e4a08ec14e074430d9";
> +    rev = "86d3eed534ef8e79f412270b955dc2ffd4d172a3";
>      fetchSubmodules = true;
> -    sha256 = "sha256-mwJm+3zMP4alcis7OFQUcH3eXlRTZhoZYtxKrvCQGc8=";
> +    sha256 = "sha256-lUoL63yFOVwTOcsGd8+pWqgcS5b3a6uuR8M4L6OvlXM=";

```suggestion
    hash = "sha256-lUoL63yFOVwTOcsGd8+pWqgcS5b3a6uuR8M4L6OvlXM=";
```
