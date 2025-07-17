From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_9: init at 12.9.1
Date: Thu, 17 Jul 2025 19:18:19 +0000
Message-ID: <405286.c3085198136@nixpkgs.nixlore.dev>
In-Reply-To: <405286@nixpkgs.nixlore.dev>
References: <405286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405286#issuecomment-3085198136
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ISTM the change in nvcc-compabilities.nix is missing

If I'm not mistaken, these are already in master:

https://github.com/NixOS/nixpkgs/blob/f8fe08a79860715ea3b57b6692ae94de74764a5f/pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix#L257
