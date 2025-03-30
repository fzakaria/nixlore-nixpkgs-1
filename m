From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.9.4 -> 3.10.0
Date: Sun, 30 Mar 2025 18:26:56 +0000
Message-ID: <394664.rc2020223859@nixpkgs.nixlore.dev>
In-Reply-To: <394664.patch.d6dab712e4c5@nixpkgs.nixlore.dev>
References: <394664@nixpkgs.nixlore.dev> <394664.patch.d6dab712e4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394664#discussion_r2020223859
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -1,29 +1,24 @@
> [...]
> +  version = "3.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "getsops";
>      repo = pname;
>      tag = "v${version}";
> -    hash = "sha256-w2RMK1Fl/k8QXV68j0Kc6shtx4vQa07RCnpgHLM8c8Q=";
> +    hash = "sha256-u5B2zjNg1Wnh8Ee240WEThhbJzxDcw/ib4u8oobTmh8=";

```suggestion
    hash = "sha256-NOZvVL4b7+TVlB6iM4HJDa5PHOjvcN0BXDMOHmqg7lU=";
```
