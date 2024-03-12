From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpoll: init at 1.5
Date: Tue, 12 Mar 2024 21:00:19 +0000
Message-ID: <295281.rc1522107728@nixpkgs.nixlore.dev>
In-Reply-To: <295281.patch.81401567b710@nixpkgs.nixlore.dev>
References: <295281@nixpkgs.nixlore.dev> <295281.patch.81401567b710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295281#discussion_r1522107728
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, cmake, pkg-config, fetchFromGitHub, libmodbus }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, pkg-config
, libmodbus
}:
```
