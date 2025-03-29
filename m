From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tuya-vacuum: init at 0.1.9
Date: Sat, 29 Mar 2025 01:53:25 +0000
Message-ID: <394045.rc2019668066@nixpkgs.nixlore.dev>
In-Reply-To: <394045.patch.d962025be72f@nixpkgs.nixlore.dev>
References: <394045@nixpkgs.nixlore.dev> <394045.patch.d962025be72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394045#discussion_r2019668066
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuya-vacuum/default.nix b/pkgs/development/python-modules/tuya-vacuum/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  dependencies = [
> +    numpy
> +    pillow
> +    six
> +    httpx
> +  ];
> +

add pytestCheckHook to nativeCheckInputs
