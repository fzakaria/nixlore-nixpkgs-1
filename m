From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensure: Init at 0.3.2
Date: Tue, 26 Dec 2023 20:01:56 +0000
Message-ID: <276339.rc1436596100@nixpkgs.nixlore.dev>
In-Reply-To: <276339.patch.2ee82b8bb135@nixpkgs.nixlore.dev>
References: <276339@nixpkgs.nixlore.dev> <276339.patch.2ee82b8bb135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276339#discussion_r1436596100
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/licensure/package.nix b/pkgs/by-name/li/licensure/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, openssl
> +, git
> +, gitls
> +,

```suggestion
```
