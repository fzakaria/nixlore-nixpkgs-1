From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 30 Apr 2025 14:44:58 +0000
Message-ID: <401753.rc2068822639@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2068471093@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2068471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2068822639
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3 ];
> +
> +  checkInputs = [ gtest ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)

done
