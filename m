From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-kvantum: init at unstable-2025-03-26
Date: Sun, 13 Apr 2025 05:26:11 +0000
Message-ID: <398265.rc2040928877@nixpkgs.nixlore.dev>
In-Reply-To: <398265.rc2040928218@nixpkgs.nixlore.dev>
References: <398265@nixpkgs.nixlore.dev> <398265.rc2040928218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398265#discussion_r2040928877
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-kvantum/package.nix b/pkgs/by-name/ro/rose-pine-kvantum/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "rose-pine-kvantum";
> +  version = "unstable-2025-03-26";

Oh, gotcha. Misremembered the 0- at the start. Give me a moment.
