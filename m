From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weevely: init at 4.0.2-unstable-2024-04-29
Date: Thu, 04 Jul 2024 06:10:42 +0000
Message-ID: <287904.rc1665177236@nixpkgs.nixlore.dev>
In-Reply-To: <287904.patch.0e8b340b79f0@nixpkgs.nixlore.dev>
References: <287904@nixpkgs.nixlore.dev> <287904.patch.0e8b340b79f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287904#discussion_r1665177236
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weevely/package.nix b/pkgs/by-name/we/weevely/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "weevely";
> +  version = "4.0.1-unstable-2023-06-18";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "epinna";
> +    repo = "weevely3";
> +    rev = "445bd88be1a7ae2a1aaa34b88a38a92786e56b84";

Maybe you should use the git tag `v4.0.2`, which makes it easier to read, see: https://github.com/epinna/weevely3/tree/v4.0.2

The commit rev you put in is neither version 4.0.1 nor 4.0.2, it's something in between them...
