From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7-segment-font: init at 3.0-unstable-2025-06-03
Date: Sun, 04 May 2025 07:11:14 +0000
Message-ID: <403915.rc2072539362@nixpkgs.nixlore.dev>
In-Reply-To: <403915.rc2072483847@nixpkgs.nixlore.dev>
References: <403915@nixpkgs.nixlore.dev> <403915.rc2072483847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403915#discussion_r2072539362
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7-segment-font/package.nix b/pkgs/by-name/_7/_7-segment-font/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "7-segment-font";
> +  version = "0-unstable-2025-02-09";
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20250209170057/https://torinak.com/font/7segment.ttf";

I used archive.org so that the build doesn't just randomly break due to a hash mismatch when the file gets updated on the original website.
