From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Mon, 11 Mar 2024 15:27:43 +0000
Message-ID: <272784.c1988713883@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1988713883
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that most of the changes were actually contained to the `cudaPackages*` attributes and to the respective file paths... OOC, I tested `cudaPackages.saxpy` here and it worked: https://github.com/SomeoneSerge/nixos-2311-unstable-cuda/blob/master/mk-overlay.nix
