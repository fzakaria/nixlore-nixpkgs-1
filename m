From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 18:07:02 +0000
Message-ID: <277116.rc1465356104@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465356104
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
