From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Thu, 11 Jan 2024 23:59:07 +0000
Message-ID: <280382.rc1449555603@nixpkgs.nixlore.dev>
In-Reply-To: <280382@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1449555603
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-together/default.nix b/pkgs/applications/version-management/git-together/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, rustPlatform, openssl, Security }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, rustPlatform
, openssl
, Security
}:
```
This is the format usually used in nixpkgs. Also, you aren't using pkgs here.
