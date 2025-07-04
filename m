From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Fri, 04 Jul 2025 05:53:30 +0000
Message-ID: <419739.rc2184478380@nixpkgs.nixlore.dev>
In-Reply-To: <419739.patch.a08205f17335@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.patch.a08205f17335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2184478380
X-GitHub-Login: ethancedwards8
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

are you able to just use `python3Packages` or is 312 necessary here?
