From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Mon, 09 Dec 2024 17:55:44 +0000
Message-ID: <358977.rc1876441541@nixpkgs.nixlore.dev>
In-Reply-To: <358977.patch.52016869e0ce@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev> <358977.patch.52016869e0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r1876441541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -1 +1,28 @@
> [...]
> +        "unshareNet"
> +        "unsharePid"
> +        "unshareIpc"
> +        "privateTmp"
> +      ]
> +    );
> +
> +    bwScript = callPackage ./bwScript.nix { };

Maybe call the nix file just wrapper or wrapperScript?
