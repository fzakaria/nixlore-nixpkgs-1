From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: init at unstable-2023-11-16
Date: Fri, 12 Jan 2024 10:10:25 +0000
Message-ID: <276437.rc1450180631@nixpkgs.nixlore.dev>
In-Reply-To: <276437.patch.939f41e18399@nixpkgs.nixlore.dev>
References: <276437@nixpkgs.nixlore.dev> <276437.patch.939f41e18399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276437#discussion_r1450180631
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, hare, harec, hareThirdParty, fetchFromSourcehut }:

```suggestion
{ lib, stdenv, hare, hareThirdParty, fetchFromSourcehut }:
```
