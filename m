From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magic-wormhole: fix build
Date: Sun, 05 May 2024 14:08:37 +0000
Message-ID: <309258.rc1590322884@nixpkgs.nixlore.dev>
In-Reply-To: <309258.patch.8825417285d7@nixpkgs.nixlore.dev>
References: <309258@nixpkgs.nixlore.dev> <309258.patch.8825417285d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309258#discussion_r1590322884
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -111,12 +115,12 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      changelog = "https://github.com/magic-wormhole/magic-wormhole/blob/${version}/NEWS.md";
>      description = "Securely transfer data between computers";
>      homepage = "https://github.com/magic-wormhole/magic-wormhole";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ asymmetric ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ asymmetric ];

@mjoerg do you want to maintain this as well? I don't use it anymore, I've switched to the Rust version when I need something like this.
