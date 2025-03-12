From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ada: 3.1.2 -> 3.1.3
Date: Wed, 12 Mar 2025 01:40:56 +0000
Message-ID: <389079.rc1990396978@nixpkgs.nixlore.dev>
In-Reply-To: <389079.patch.6c7903b22aff@nixpkgs.nixlore.dev>
References: <389079@nixpkgs.nixlore.dev> <389079.patch.6c7903b22aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389079#discussion_r1990396978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
> @@ -3,17 +3,18 @@
>    stdenv,
>    fetchFromGitHub,
>    cmake,
> +  nix-update-script,

```suggestion
```
