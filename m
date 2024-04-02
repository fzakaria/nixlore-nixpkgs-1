From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Tue, 02 Apr 2024 20:36:16 +0000
Message-ID: <300749.rc1548574233@nixpkgs.nixlore.dev>
In-Reply-To: <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1548574233
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "jim-easterbrook";
> +    repo = "Photini";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-CYuMMySCQ2d0aVqfXHcRjXnH5H59bPtueCKqjso7QmU=";
> +  };
> +  pyproject = true;
> +
> +  nativeBuildInputs = with python3Packages;  [

https://github.com/NixOS/nixpkgs/commit/4d0cca465476a1142c187198c9fe3fcd89aec6d1
nativeBuildInputs -> build-system
