From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stack-client: init at 5.3.1
Date: Thu, 13 Feb 2025 01:23:19 +0000
Message-ID: <381572.rc1953635234@nixpkgs.nixlore.dev>
In-Reply-To: <381572.r2613601410@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev> <381572.r2613601410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572#discussion_r1953635234
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stack-client/kdsingleapplication.nix b/pkgs/by-name/st/stack-client/kdsingleapplication.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qt6.qtbase ];
> +
> +  cmakeFlags = [ "-DKDSingleApplication_QT6=true" ];
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {

remove with lib;
