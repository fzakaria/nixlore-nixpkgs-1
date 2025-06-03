From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:04:14 +0000
Message-ID: <406740.rc2125083238@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2114824112@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2114824112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125083238
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/generated/packages.json b/pkgs/development/cuda-modules/_cuda/db/generated/packages.json
> @@ -0,0 +1,4934 @@
> [...]
> +        "2.7.53": {
> +          "9fa17e62079fc1fadd1046b8a99dad39d1813cbc70c08bad8f30dc7946ba6894": 1
> +        },
> +        "2.9.5": {
> +          "fd31bcf21b2244f217f9ffaa64cda9c066ed06d68b30925d520f2096a0400b2c": 1
> +        }
> +      },
> +      "tensorrt": {},

Ah, sorry for the confusion. Those are still picked up from `tensorrt/releases.nix` (and add a bit to the eval time...). I left them out of `_rawManifests` on purpose (`_includeReleaseFiles = false`)
