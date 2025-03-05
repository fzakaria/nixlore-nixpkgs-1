From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tahoe-lafs: unstable-2021-07-09 -> 1.19.0
Date: Wed, 05 Mar 2025 10:07:28 +0000
Message-ID: <387244.rc1981087301@nixpkgs.nixlore.dev>
In-Reply-To: <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
References: <387244@nixpkgs.nixlore.dev> <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387244#discussion_r1981087301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
> @@ -79,62 +39,57 @@ python3Packages.buildPythonApplication rec {
> [...]
>    '';
>  
> -  nativeBuildInputs = with python3Packages; [
> +  build-system = with python3Packages; [
> +    hatch-vcs
> +    hatchling
> +
> +    # docs

Those should be in nativeBuildInputs
