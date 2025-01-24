From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: 1.25.2-unstable-2024-12-30 -> 2.0.0
Date: Fri, 24 Jan 2025 01:44:20 +0000
Message-ID: <376079.rc1927972535@nixpkgs.nixlore.dev>
In-Reply-To: <376079.rc1927755841@nixpkgs.nixlore.dev>
References: <376079@nixpkgs.nixlore.dev> <376079.rc1927755841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376079#discussion_r1927972535
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -65,15 +66,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    ++ (with python3Packages; [
> -      pytest-asyncio
> -      pytestCheckHook
> -    ]);
> +  nativeCheckInputs = with python3Packages; [
> +    pytest-asyncio
> +    pytestCheckHook
> +    versionCheckHook

Thank you, updated :+1:
