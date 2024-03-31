From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RABBIT: init at 1.0.0
Date: Sun, 31 Mar 2024 13:30:50 +0000
Message-ID: <300209.rc1545670863@nixpkgs.nixlore.dev>
In-Reply-To: <300209.rc1545612061@nixpkgs.nixlore.dev>
References: <300209@nixpkgs.nixlore.dev> <300209.rc1545612061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300209#discussion_r1545670863
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "RABBIT";
> +    rev = version;
> +    hash = "sha256-IRG3OcWutkZA4oegeEIDyaIadl3dLaMneqOt/H2/Il4=";
> +  };
> +
> +  pythonRelaxDeps = true;
> +
> +  nativeBuildInputs = [

First time too !
