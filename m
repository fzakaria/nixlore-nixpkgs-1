From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-png: init at unstable-2023-09-09
Date: Wed, 10 Jan 2024 19:18:48 +0000
Message-ID: <272001.rc1447842777@nixpkgs.nixlore.dev>
In-Reply-To: <272001.patch.9f8f6132e337@nixpkgs.nixlore.dev>
References: <272001@nixpkgs.nixlore.dev> <272001.patch.9f8f6132e337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272001#discussion_r1447842777
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-png/default.nix b/pkgs/development/hare-third-party/hare-png/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, hare, harec, hareThirdParty, fetchFromSourcehut }:

```suggestion
{ lib, stdenv, hare, hareThirdParty, fetchFromSourcehut }:
```
