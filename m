From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.nccl-tests: 2.13.6 -> 2.13.8
Date: Tue, 07 Nov 2023 20:48:16 +0000
Message-ID: <266078.c1800061088@nixpkgs.nixlore.dev>
In-Reply-To: <266078@nixpkgs.nixlore.dev>
References: <266078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266078#issuecomment-1800061088
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266078 --extra-nixpkgs-config '{
      allowUnfree = true;
      cudaSupport = true;
      cudaCapabilities = [ "8.9" ];
      packageOverrides = pkgs: { cudaPackages = pkgs.lib.recurseIntoAttrs pkgs.cudaPackages_11_8; };
    }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cudaPackages.nccl-tests
