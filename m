From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Wed, 01 Nov 2023 13:57:33 +0000
Message-ID: <264241.rc1378837618@nixpkgs.nixlore.dev>
In-Reply-To: <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1378837618
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform

```suggestion
, rustPlatform
, darwin
```
