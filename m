From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Tue, 07 Nov 2023 20:39:43 +0000
Message-ID: <266115.c1800027453@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115#issuecomment-1800027453
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266115 --extra-nixpkgs-config '{
      allowUnfree = true;
      cudaSupport = true;
      cudaCapabilities = [ "8.9" ];
      packageOverrides = pkgs: { cudaPackages = pkgs.lib.recurseIntoAttrs pkgs.cudaPackages_11_8; };
    }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cudaPackages.cuda-samples
