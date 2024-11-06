From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwe-client-cli: 0.3.2 -> 0.3.3
Date: Wed, 06 Nov 2024 16:24:55 +0000
Message-ID: <339629.rc1831357026@nixpkgs.nixlore.dev>
In-Reply-To: <339629.patch.09c082cffeb5@nixpkgs.nixlore.dev>
References: <339629@nixpkgs.nixlore.dev> <339629.patch.09c082cffeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339629#discussion_r1831357026
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -9,20 +9,20 @@
> [...]
> -  version = "0.3.2";
> +  version = "0.3.3";
>    src = fetchFromGitHub {
>      owner = "NotBalds";
>      repo = "cwe-client-cli";
>      rev = "v${version}";
> -    hash = "sha256-7zzmYwuQ+Sg8hf1zuKtKUMgk0Is1YJB4WdOKdxtWRA0=";
> +    hash = "sha256-pL0jPS+zNRI+ED08LBBKb1ql4fxEVrKAsC8Upy2i/2U=";

```suggestion
    hash = "sha256-3ehzERWV0/hV0Suy9LtCcp+xmaD13Chgu4a0gPT7cHs=";
```
