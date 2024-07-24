From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin: fix build
Date: Wed, 24 Jul 2024 03:38:41 +0000
Message-ID: <328864.rc1689062311@nixpkgs.nixlore.dev>
In-Reply-To: <328864.patch.68dff9dcf685@nixpkgs.nixlore.dev>
References: <328864@nixpkgs.nixlore.dev> <328864.patch.68dff9dcf685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328864#discussion_r1689062311
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -121,11 +122,6 @@ final: prev: {
>          };
>        }
>      ] ++ oldAttrs.dependencies;
> -
> -    meta = oldAttrs.meta // {
> -      # ModuleNotFoundError: No module named 'distutils'
> -      broken = true;

Please still mark as broken on darwin
