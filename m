From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Thu, 30 Nov 2023 00:21:58 +0000
Message-ID: <271023.rc1410016135@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1410008117@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1410008117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1410016135
X-GitHub-Login: kirillrdy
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

```
[nix-shell:~/.cache/nixpkgs-review/pr-271023-3]$ ls ./results/pywalfox-native/bin/pywalfox 
./results/pywalfox-native/bin/pywalfox

```
https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md#deprecations-sec-release-2311-lib-deprecations
