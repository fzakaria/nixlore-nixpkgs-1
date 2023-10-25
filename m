From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 14:17:13 +0000
Message-ID: <263242.rc1371851214@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1371090341@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1371090341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371851214
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, fetchFromGitLab
> +, python3Packages
> +, wrapGAppsHook4
> +, gst_all_1
> +, gobject-introspection
> +, gtk4
> +, yt-dlp

> using `buildPythonPath` as suggested below removes this requirement.

Wait, how?
