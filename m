From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Wed, 08 Jul 2026 09:36:52 +0000
Message-ID: <402598.rc3542845072@nixpkgs.nixlore.dev>
In-Reply-To: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r3542845072
X-GitHub-Login: FliegendeWurst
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

pnpm 9 is planned to be removed #529285
