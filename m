From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.12.4 -> 2.13.0
Date: Sun, 28 Apr 2024 16:42:59 +0000
Message-ID: <307020.rc1582240062@nixpkgs.nixlore.dev>
In-Reply-To: <307020.rc1582150581@nixpkgs.nixlore.dev>
References: <307020@nixpkgs.nixlore.dev> <307020.rc1582150581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307020#discussion_r1582240062
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -371,18 +373,18 @@ let
> [...]
> -  version = "2.12.4";
> +  version = "2.13.0";
>    src = fetchFromGitHub {
>      owner = "go-skynet";
>      repo = "LocalAI";
> -    rev = "v${version}";
> -    hash = "sha256-piu2B6u4ZfxiOd9SXrE7jiiiwL2SM8EqXo2s5qeKRl0=";
> +    rev = "V${version}";

Thanks for testing. The project changed the tag name.
I updated the PR.
