From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fastfetch:_2.33.0_=E2=86=92_2.34.0?=
Date: Thu, 09 Jan 2025 17:39:11 +0000
Message-ID: <372438.rc1909214434@nixpkgs.nixlore.dev>
In-Reply-To: <372438.patch.e46a62c61ac4@nixpkgs.nixlore.dev>
References: <372438@nixpkgs.nixlore.dev> <372438.patch.e46a62c61ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372438#discussion_r1909214434
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -45,13 +45,13 @@
> [...]
>    pname = "fastfetch";
> -  version = "2.33.0";
> +  version = "2.34.0";
>  
>    src = fetchFromGitHub {
>      owner = "fastfetch-cli";
>      repo = "fastfetch";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
