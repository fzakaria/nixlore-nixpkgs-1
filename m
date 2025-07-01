From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 01 Jul 2025 00:05:00 +0000
Message-ID: <421352.rc2176165989@nixpkgs.nixlore.dev>
In-Reply-To: <421352.rc2176123217@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev> <421352.rc2176123217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#discussion_r2176165989
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kurva/package.nix b/pkgs/by-name/ku/kurva/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  kdePackages,
> +}:
> +stdenv.mkDerivation rec {

How do you know this? Is there some easy benchmark I can run for this?

(Note: I ask out of curiosity. I think `finalAttrs` also recursively propagates overrides while `rec` doesn't)
