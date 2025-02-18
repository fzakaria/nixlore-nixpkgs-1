From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 13:48:37 +0000
Message-ID: <378226.c2665772713@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2665772713
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `rocmPackages_5` needs to be removed from these packages as well:

```nix
pkgs/development/compilers/opensycl/default.nix
13:, rocmPackages_5
23:  rocmPackages = rocmPackages_5;

pkgs/development/libraries/science/math/magma/generic.nix
18:  rocmPackages_5,
50:  rocmPackages = rocmPackages_5;

pkgs/development/python-modules/torch/default.nix
95:  rocmPackages_5,
115:  rocmPackages = rocmPackages_5;
```
