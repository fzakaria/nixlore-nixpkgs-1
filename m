From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atkinson-hyperlegible-next: init at 2.001-unstable-2025-02-21, atkinson-hyperlegible-mono: init at 2.001-unstable-2024-11-20
Date: Tue, 25 Feb 2025 09:45:58 +0000
Message-ID: <384429.rc1969391078@nixpkgs.nixlore.dev>
In-Reply-To: <384429.r2640358892@nixpkgs.nixlore.dev>
References: <384429@nixpkgs.nixlore.dev> <384429.r2640358892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384429#discussion_r1969391078
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next-mono/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "atkinson-hyperlegible-next-mono";

Seems the Braille Institute actually only calls it "Atkinson Hyperlegible Mono", according to the official website: https://www.brailleinstitute.org/freefont/
