From: "confusedalex" <confusedalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ask-mai: init at 0.19.0
Date: Sat, 14 Dec 2024 09:24:52 +0000
Message-ID: <365024.rc1884994244@nixpkgs.nixlore.dev>
In-Reply-To: <365024.rc1884650109@nixpkgs.nixlore.dev>
References: <365024@nixpkgs.nixlore.dev> <365024.rc1884650109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365024#discussion_r1884994244
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ask-mai/package.nix b/pkgs/by-name/as/ask-mai/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +}:
> +let
> +  pname = "ask-mai";
> +  version = "0.2.0";
> +  src = fetchFromGitHub {
> +    owner = "rainu";
> +    repo = "ask-mai";
> +    rev = "v${version}";

thanks!
