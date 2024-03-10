From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Sun, 10 Mar 2024 14:31:12 +0000
Message-ID: <282756.rc1518869499@nixpkgs.nixlore.dev>
In-Reply-To: <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1518869499
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,31 @@
> +{ stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, wxGTK31
> +, lib
> +, withGui ? true
> +}:

Nit:

```suggestion
{ lib
, autoreconfHook
, fetchFromGitHub
, stdenv
, wxGTK31
, withGui ? true
}:
```
