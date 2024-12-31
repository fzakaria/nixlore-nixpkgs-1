From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.8.21 -> 0.8.28; fix build
Date: Tue, 31 Dec 2024 14:48:26 +0000
Message-ID: <369643.rc1900147289@nixpkgs.nixlore.dev>
In-Reply-To: <369643.rc1900146289@nixpkgs.nixlore.dev>
References: <369643@nixpkgs.nixlore.dev> <369643.rc1900146289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369643#discussion_r1900147289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solc/package.nix b/pkgs/by-name/so/solc/package.nix
> @@ -143,7 +141,6 @@ let
>            popd
>          '';
>  
> -        doInstallCheck = true;
>          installCheckPhase = ''
>            $out/bin/solc --version > /dev/null

Sure, good idea. Done
