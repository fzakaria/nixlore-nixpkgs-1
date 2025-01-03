From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: 2.1.1 -> 2.2.1
Date: Fri, 03 Jan 2025 10:30:17 +0000
Message-ID: <369751.rc1901655266@nixpkgs.nixlore.dev>
In-Reply-To: <369751.patch.61f481492906@nixpkgs.nixlore.dev>
References: <369751@nixpkgs.nixlore.dev> <369751.patch.61f481492906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369751#discussion_r1901655266
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-valgrind/package.nix b/pkgs/by-name/ca/cargo-valgrind/package.nix
> @@ -9,16 +9,16 @@
> [...]
> +  version = "2.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "jfrimmel";
>      repo = "cargo-valgrind";
> -    rev = "v${version}";
> -    sha256 = "sha256-l/1paghG/ARD0JfzNh0xj2UD5kW6FddM8Xrd/FCygYc=";
> +    rev = "${version}";

```suggestion
    tag = "${version}";
```
