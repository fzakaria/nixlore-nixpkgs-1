From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Thu, 06 Jun 2024 11:35:13 +0000
Message-ID: <270372.rc1629352074@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1627940020@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1627940020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1629352074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +              ]
> +              ++ lib.optionals (! enableUnfree) [
> +                "FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
> +              ])
> +            )
> +        )
> +      ]
> +    )

or that, it also doesn't go off by so much
