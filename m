From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Thu, 29 May 2025 18:14:10 +0000
Message-ID: <412144.c2920195887@nixpkgs.nixlore.dev>
In-Reply-To: <412144@nixpkgs.nixlore.dev>
References: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144#issuecomment-2920195887
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Worth noting that I couldn't actually check if Hydra builds the package because when I try to search for `linuxPackages_6_15.virtualbox`, Hydra times out and returns an internal server error.~~

Found it! https://hydra.nixos.org/build/298317205
