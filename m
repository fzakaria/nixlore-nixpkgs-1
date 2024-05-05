From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Sun, 05 May 2024 22:19:30 +0000
Message-ID: <296562.rc1590431328@nixpkgs.nixlore.dev>
In-Reply-To: <296562.patch.3ac1afe403d9@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev> <296562.patch.3ac1afe403d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#discussion_r1590431328
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-zhooks/package.nix b/pkgs/by-name/zs/zsh-zhooks/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
}:
```

Formatted as per RFC 0166 with package `nixfmt-rfc-style`
