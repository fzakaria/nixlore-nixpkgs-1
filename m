From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Sat, 17 May 2025 23:03:36 +0000
Message-ID: <406611.rc2094235266@nixpkgs.nixlore.dev>
In-Reply-To: <406611.r2848442439@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.r2848442439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2094235266
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-udev-rules/package.nix b/pkgs/by-name/he/heimdall-udev-rules/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  heimdall,
> +  lib,
> +  runCommandLocal,
> +}:
> +
> +runCommandLocal "heimdall-udev-rules"

If I'm looking at the build output correctly the derivation name is currently not getting versioned. I somewhat doubt that that is intentional, but I'm also not sure if it's a requirement in the first place.

Just wanted to point it out, feel free to mark as resolved without further comment if having this non-versioned is totally fine.
