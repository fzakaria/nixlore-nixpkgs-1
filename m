From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxengine: init at unstable-2025-04-14
Date: Mon, 04 Aug 2025 16:19:20 +0000
Message-ID: <425174.rc2251972719@nixpkgs.nixlore.dev>
In-Reply-To: <425174.patch.c3cf66ac6325@nixpkgs.nixlore.dev>
References: <425174@nixpkgs.nixlore.dev> <425174.patch.c3cf66ac6325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425174#discussion_r2251972719
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxengine/package.nix b/pkgs/by-name/fl/fluxengine/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fmt,
> +  wxGTK32,
> +  wrapGAppsHook3,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "fluxengine";
> +  version = "unstable-2025-04-14";

The `version` however should start with a numeric value, either the latest available tag (or taken from a build manifest), or 0, if there's no tags or versioning or it's not good (like `mar2024`, whose chronilogical sort doesn't match the alphabetic one)

i hope i'm not too verbose :sweat_smile:
