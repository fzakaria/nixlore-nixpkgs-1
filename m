From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Tue, 31 Dec 2024 15:06:48 +0000
Message-ID: <369124.rc1900155064@nixpkgs.nixlore.dev>
In-Reply-To: <369124.rc1899153383@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev> <369124.rc1899153383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#discussion_r1900155064
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
> @@ -28,6 +39,8 @@ rustPlatform.buildRustPackage rec {
>      version = testers.testVersion { package = nixel; };
>    };
>  
> +  passthru.updateScript = lib.getExe nix-update;

Worked this time :shrug:
