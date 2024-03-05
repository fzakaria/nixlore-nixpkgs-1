From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] deepin desktop environment: Minor update
Date: Tue, 05 Mar 2024 20:08:57 +0000
Message-ID: <272406.rc1513426070@nixpkgs.nixlore.dev>
In-Reply-To: <272406.patch.69cfd69c5484@nixpkgs.nixlore.dev>
References: <272406@nixpkgs.nixlore.dev> <272406.patch.69cfd69c5484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272406#discussion_r1513426070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-api/default.nix b/pkgs/desktops/deepin/go-package/dde-api/default.nix
> @@ -21,24 +21,16 @@
> [...]
>      repo = pname;
>      rev = version;
> -    hash = "sha256-kdf1CoZUyda6bOTW0WJTgaXYhocrjRU9ptj7i+k8aaQ=";
> +    hash = "sha256-ht5IaXi4nz0/U1zqp4JTiDkQ3NB69q24MgWfu45SpoY=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
