From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Remove pointless update script from the main package
Date: Sat, 19 Apr 2025 15:22:49 +0000
Message-ID: <398618.rc2051507040@nixpkgs.nixlore.dev>
In-Reply-To: <398618.patch.1d8647a28ca6@nixpkgs.nixlore.dev>
References: <398618@nixpkgs.nixlore.dev> <398618.patch.1d8647a28ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398618#discussion_r2051507040
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -113,17 +113,6 @@ buildNpmPackage {
>      })
>    ];
>  
> -  passthru.updateScript = nix-update-script {

Please also remove unused variable in input field
