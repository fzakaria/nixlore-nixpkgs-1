From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:48:52 +0000
Message-ID: <297626.rc1536470143@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536470143
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -1,7 +1,8 @@
>  { lib
>  , fetchFromGitHub
>  , runCommand
> -, pkgsBuildBuild
> +, yallback
> +, yara

See https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536460028
