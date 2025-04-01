From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Modules.highctidh: init at 1.0.2025051200
Date: Tue, 01 Apr 2025 17:44:06 +0000
Message-ID: <395228.rc2023388046@nixpkgs.nixlore.dev>
In-Reply-To: <395228.patch.d6f34d558aa1@nixpkgs.nixlore.dev>
References: <395228@nixpkgs.nixlore.dev> <395228.patch.d6f34d558aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395228#discussion_r2023388046
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +        pyproject = true;
> +
> +        nativeBuildInputs = with python3Packages; [
> +          pypaBuildHook
> +          pythonImportsCheckHook
> +          pythonRemoveBinBytecodeHook
> +          setuptoolsBuildHook
> +          pipInstallHook

Did I miss any important hooks?
