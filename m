From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{o,p,q}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 17:11:15 +0000
Message-ID: <424370.rc2202826878@nixpkgs.nixlore.dev>
In-Reply-To: <424370.rc2202820347@nixpkgs.nixlore.dev>
References: <424370@nixpkgs.nixlore.dev> <424370.rc2202820347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424370#discussion_r2202826878
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pentestgpt/package.nix b/pkgs/by-name/pe/pentestgpt/package.nix
> @@ -16,6 +16,8 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-m0R/kMmbr5Ixuqvw6ZRoaAGCnI3j86Iwk4+TYqv0WbU=";
>    };
>  
> +  build-system = with python3.pkgs; [ setuptools ];
> +
>    pythonRelaxDeps = [ "playwright" ];
>    pythonRemoveDeps = [
>      "beautifulsoup4"

Nice catch
