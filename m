From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Wed, 12 Mar 2025 12:50:20 +0000
Message-ID: <389115.rc1991436392@nixpkgs.nixlore.dev>
In-Reply-To: <389115.rc1990284711@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev> <389115.rc1990284711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#discussion_r1991436392
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

Why did you mark this as resolved? @otavio
