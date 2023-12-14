From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.17.2 -> 0.18.0
Date: Thu, 14 Dec 2023 22:57:09 +0000
Message-ID: <274304.rc1427387208@nixpkgs.nixlore.dev>
In-Reply-To: <274304.patch.a3bc72da0473@nixpkgs.nixlore.dev>
References: <274304@nixpkgs.nixlore.dev> <274304.patch.a3bc72da0473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274304#discussion_r1427387208
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "0.18.0";
>  
>    src = fetchFromGitHub {
>      owner = "thedodd";
>      repo = "trunk";
>      rev = "v${version}";
> -    sha256 = "sha256-A6h8TmYK5WOcmANk/uM9QO1h767BWASWTwLthtKqrEk=";
> +    sha256 = "sha256-riebGbDCqkJTkDmvXCuD0ywjSfGfLgxywkHUPlGzCgI=";

```suggestion
    hash = "sha256-riebGbDCqkJTkDmvXCuD0ywjSfGfLgxywkHUPlGzCgI=";
```
