From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:44:25 +0000
Message-ID: <281814.rc1458676170@nixpkgs.nixlore.dev>
In-Reply-To: <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.patch.81d9d36ea917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458676170
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv

```suggestion
, stdenv
, makeWrapper
, python3
, openssh
, rsync
, findutils
```
