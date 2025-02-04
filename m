From: "andreaswolf" <andreaswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2024-04-09-unstable -> 2.0.0
Date: Tue, 04 Feb 2025 08:53:35 +0000
Message-ID: <379184.rc1940750443@nixpkgs.nixlore.dev>
In-Reply-To: <379184.rc1940193817@nixpkgs.nixlore.dev>
References: <379184@nixpkgs.nixlore.dev> <379184.rc1940193817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379184#discussion_r1940750443
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zd/zdns/package.nix b/pkgs/by-name/zd/zdns/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "zmap";
>      repo = pname;
> -    rev = "ac6c7f30a7f5e11f87779f5275adeed117227cd6";
> -    hash = "sha256-que2uzIH8GybU6Ekumg/MjgBHSmFCF+T7PWye+25kaY=";
> +    rev = "c889e07be3b4991f5ef67c41ad1c0f76e5a2b4df";

Fixed while adjusting the commit message. Thanks for the pointer!
