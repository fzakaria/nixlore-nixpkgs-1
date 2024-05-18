From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 18 May 2024 20:21:52 +0000
Message-ID: <290715.rc1605892090@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1605890264@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1605890264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1605892090
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, fetchurl
> +, nodejs
> +, stdenvNoCC
> +, testers
> +, withNode ? true

It was enabled in the Yarn top-level package so I thought I should do the same for pnpm.
