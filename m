From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stack-client: init at 5.3.1
Date: Thu, 13 Feb 2025 01:24:21 +0000
Message-ID: <381572.rc1953635854@nixpkgs.nixlore.dev>
In-Reply-To: <381572.patch.2e3bbcb2cded@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev> <381572.patch.2e3bbcb2cded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572#discussion_r1953635854
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stack-client/package.nix b/pkgs/by-name/st/stack-client/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ];
> +
> +    meta = with lib; {
> +      description = "C++ Qt client library for Libre Graph API";
> +      homepage = "https://github.com/owncloud/libre-graph-api-cpp-qt-client";
> +      license = licenses.asl20;
> +      platforms = platforms.linux;
> +    };

this should be its own package in its own directory
