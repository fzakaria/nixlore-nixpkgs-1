From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Mon, 20 Jul 2026 04:17:50 +0000
Message-ID: <402598.rc3612004215@nixpkgs.nixlore.dev>
In-Reply-To: <402598.rc3542845072@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.rc3542845072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r3612004215
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  stdenv,
> +  nodejs,
> +  fetchFromGitHub,
> +  pnpm_9,

Looks like requiring @OluchiTheAnalyst to update this PR to use newer version, later version such as 0.40.3 should be installable using later pnpm versions.
