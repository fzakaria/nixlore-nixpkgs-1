From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Fri, 19 Dec 2025 18:55:29 +0000
Message-ID: <360310.rc2635991088@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r2635991088
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "angr-management";
> +  version = "9.2.147";

This needs to be `9.2.154` now to match the version of `angr` that we currently use.
