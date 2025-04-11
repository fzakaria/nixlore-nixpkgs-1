From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Fri, 11 Apr 2025 20:42:32 +0000
Message-ID: <397794.rc2040274205@nixpkgs.nixlore.dev>
In-Reply-To: <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2040274205
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ruby
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
