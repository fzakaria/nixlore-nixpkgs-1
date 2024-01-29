From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:46:24 +0000
Message-ID: <277661.rc1470118486@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1470103151@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1470103151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470118486
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +, kmod
> +, lib
> +, python3
> +, toybox
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "handheld-daemon";
> +  version = "1.1.0";

Thanks for the review!

Let's merge 1.1.0, and then follow up with a version bump.  There are some new environ vars that need to be set in the new version.
