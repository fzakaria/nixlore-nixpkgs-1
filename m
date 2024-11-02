From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mysql-shell-innovation: 8.4.0 -> 9.0.0,mysql-shell_8: init at 8.4.1,mysql-shell: point to mysql-shell_8
Date: Sat, 02 Nov 2024 03:32:27 +0000
Message-ID: <324270.rc1826462849@nixpkgs.nixlore.dev>
In-Reply-To: <324270.rc1826005929@nixpkgs.nixlore.dev>
References: <324270@nixpkgs.nixlore.dev> <324270.rc1826005929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324270#discussion_r1826462849
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1052,14 +1052,19 @@ with pkgs;
> [...]
> +      inherit (darwin.apple_sdk.frameworks) CoreServices;
> +      antlr = antlr4_10;
> +      icu =  icu73;
> +      protobuf = protobuf_24;
> +    };
> +  })
> +  mysql-shell_8
> +  ;

See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
