From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Thu, 25 Apr 2024 20:49:34 +0000
Message-ID: <305305.rc1580110215@nixpkgs.nixlore.dev>
In-Reply-To: <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1580110215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -169,13 +170,29 @@ let
>        "-DENABLE_BZIP2_PLUGIN=yes"
>      ];
>    };
> +
> +  millepede-ii = stdenv.mkDerivation rec {
> +    pname = "millepede-ii";
> +    version = "V04-13-06";

```suggestion
    version = "04-13-06";
```
we strip version prefixes like v, REL or the package name.
