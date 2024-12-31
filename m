From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.8.21 -> 0.8.28; fix build
Date: Tue, 31 Dec 2024 14:46:13 +0000
Message-ID: <369643.rc1900146289@nixpkgs.nixlore.dev>
In-Reply-To: <369643.patch.3b085fd66da9@nixpkgs.nixlore.dev>
References: <369643@nixpkgs.nixlore.dev> <369643.patch.3b085fd66da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369643#discussion_r1900146289
X-GitHub-Login: drupol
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

I think we can add the missing hooks in this PR.
