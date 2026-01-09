From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxodraw: init at 2.1-0-unstable-2025-01-18
Date: Fri, 09 Jan 2026 22:34:41 +0000
Message-ID: <417328.rc2677804830@nixpkgs.nixlore.dev>
In-Reply-To: <417328.rc2261975485@nixpkgs.nixlore.dev>
References: <417328@nixpkgs.nixlore.dev> <417328.rc2261975485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417328#discussion_r2677804830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaxodraw/package.nix b/pkgs/by-name/ja/jaxodraw/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  copyDesktopItems,
> +  jdk,
> +  jre,
> +}:
> +
> +let
> +  version = "2.1-0-unstable-2025-01-18";
> +  description = "Java program for drawing Feynman diagrams";

Using rec here is despite what all people tell, not a death sinn.
