From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 29 May 2025 22:10:04 +0000
Message-ID: <406740.rc2114824112@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.72ed55c84f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2114824112
X-GitHub-Login: ConnorBaker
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

I'm guessing something will need to be done similar to the hand-crafted manifests I made: https://github.com/ConnorBaker/cuda-packages/tree/2fc8ba8c37acee427a94cdd1def55c2ec701ad82/pkgs/development/cuda-modules/manifests/tensorrt
