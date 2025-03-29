From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: 0.1.66 -> 0.1.68, add versionCheckHook, use finalAttrs pattern
Date: Sat, 29 Mar 2025 08:57:13 +0000
Message-ID: <394229.rc2019756660@nixpkgs.nixlore.dev>
In-Reply-To: <394229.patch.353c7943f5a4@nixpkgs.nixlore.dev>
References: <394229@nixpkgs.nixlore.dev> <394229.patch.353c7943f5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394229#discussion_r2019756660
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
> @@ -3,19 +3,21 @@
> [...]
> +  version = "0.1.68";
>  
>    src = fetchFromGitHub {
>      owner = "paepckehh";
>      repo = "opnborg";
> -    rev = "v${version}";
> -    hash = "sha256-7WYDkAHhCrVghNd+77XfwF1WwYJ8azt0Twn4d/rDjU8=";
> +    rev = "v${finalAttrs.version}";

Use tag
