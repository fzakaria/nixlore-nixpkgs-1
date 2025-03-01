From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Sat, 01 Mar 2025 17:50:55 +0000
Message-ID: <385824.rc1976465097@nixpkgs.nixlore.dev>
In-Reply-To: <385824.patch.358f9287bb31@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev> <385824.patch.358f9287bb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824#discussion_r1976465097
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dependencies = [
> +    sphinx
> +    libclang
> +  ];
> +
> +  pythonImportsCheck = [ "hawkmoth" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
