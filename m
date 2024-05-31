From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 22:19:35 +0000
Message-ID: <270372.rc1622992832@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1622200097@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1622200097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622992832
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +              ++ lib.optionals (! enableUnfree) [
> +                "FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
> +              ]
> +            )
> +        )
> +      ]
> +    )
> +  ];

Why would I not? I'm trying to make sure the app works on the platform the user is trying to install to.
