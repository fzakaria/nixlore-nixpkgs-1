From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: 1.9 -> 1.9.1
Date: Wed, 28 Feb 2024 02:57:06 +0000
Message-ID: <291975.rc1505268868@nixpkgs.nixlore.dev>
In-Reply-To: <291975.patch.f2bd16d83d63@nixpkgs.nixlore.dev>
References: <291975@nixpkgs.nixlore.dev> <291975.patch.f2bd16d83d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291975#discussion_r1505268868
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autotiling/default.nix b/pkgs/misc/autotiling/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "nwg-piotr";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-0wZg4FvBo2AyVRexY3ZJhBTqUwElqyIHD5bLJ84WynE=";
> +    sha256 = "sha256-PTMF9w4PMkKuhjLAP7856lOOiuyj5YZOoax0K9bgGgQ=";

```suggestion
    hash = "sha256-PTMF9w4PMkKuhjLAP7856lOOiuyj5YZOoax0K9bgGgQ=";
```
