From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Thu, 10 Jul 2025 12:48:27 +0000
Message-ID: <419739.rc2197644850@nixpkgs.nixlore.dev>
In-Reply-To: <419739.rc2184478380@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.rc2184478380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2197644850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python312Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python312Packages.buildPythonApplication rec {

> Have you actually tried running it with 3.13? Maybe it works fine.

(even though they do not enable it upstream)
