From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gitkraken:_10.6.0_=E2=86=92_10.6.1?=
Date: Thu, 16 Jan 2025 18:51:01 +0000
Message-ID: <374005.rc1919039035@nixpkgs.nixlore.dev>
In-Reply-To: <374005.rc1918143903@nixpkgs.nixlore.dev>
References: <374005@nixpkgs.nixlore.dev> <374005.rc1918143903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374005#discussion_r1919039035
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
> @@ -91,6 +91,7 @@ let
>        evanjs
>        arkivm
>        nicolas-goudry
> +      Rishik-Y

Don’t take it wrong but did you read the link I provided?

The commit adding yourself as a maintainer should:
- be the first one (before changes are done to the package)
- be formatted as follow: `maintainers: add <handle>`
