From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jurigged: init at 0.6.0
Date: Fri, 07 Feb 2025 23:02:09 +0000
Message-ID: <378941.rc1947298193@nixpkgs.nixlore.dev>
In-Reply-To: <378941.patch.38fb6def39f4@nixpkgs.nixlore.dev>
References: <378941@nixpkgs.nixlore.dev> <378941.patch.38fb6def39f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378941#discussion_r1947298193
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-ouyKLAGAOZ6oON/NzDRMqJ+XuKopO8F7IrLAI6ugb7w=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  pythonImportsCheck = [ "codefind" ];
> +
> +  meta = with lib; {

remove with lib;
