From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Thu, 30 Nov 2023 00:10:17 +0000
Message-ID: <271023.rc1410009477@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1410008117@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1410008117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1410009477
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    pythonImportsCheck = [ "pywalfox" ];
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/Frewacom/pywalfox-native";
> +      description = "Native app used alongside the Pywalfox addon";
> +      mainProgram = "pywalfox";
> +      license = licenses.mpl20;
> +      maintainers = with maintainers; [ tsandrini ];

> please add `mainProgram = "pywalfox";`

It is there? Or? I was testing it via flakes (`nix run .#pywalfox-native`) or am I missing something else?
