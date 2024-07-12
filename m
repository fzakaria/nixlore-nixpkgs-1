From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.llvm-tf
Date: Fri, 12 Jul 2024 21:04:11 +0000
Message-ID: <326648.c2226351150@nixpkgs.nixlore.dev>
In-Reply-To: <326648@nixpkgs.nixlore.dev>
References: <326648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326648#issuecomment-2226351150
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Fri, 12 Jul 2024, maralorn wrote:

> It is quite common for packages being broken at one time and getting marked broken, but we have no automatism to detect when
> they start working without intervention again.
> The build error in question is linked in the .../broken.yaml file in nixpkgs:
>
>   - llvm-tf # failure in job https://hydra.nixos.org/build/233211770 at 2023-09-02

Thanks a lot! That's quite long ago. Can we simply unbreak the package? I 
remember, the last time I tried to remove it from broken.yaml, but that 
file was automatically generated.
