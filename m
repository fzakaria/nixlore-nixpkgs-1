From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: add nvjpeg support
Date: Fri, 03 Jan 2025 01:50:15 +0000
Message-ID: <370396.c2568598902@nixpkgs.nixlore.dev>
In-Reply-To: <370396@nixpkgs.nixlore.dev>
References: <370396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370396#issuecomment-2568598902
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Python has a way to pass a different stdenv and CUDA packages are built using their own stdenv.
> > > 
> > > 
> > > Please clarify what this means exactly. I don't know what "python has a different way to pass stdenv" means and when it comes to CUDA, should I make a separate package with the CUDA builder which only compiles the cuda kernels?
> > 
> > 
> > https://github.com/NixOS/nixpkgs/blob/a981ebf8bbcf8abf26b12c6afa79682e08bdbabe/pkgs/development/python-modules/vllm/default.nix#L64
> 
> Alright, try now

It's in the queue to run overnight here.

![image](https://github.com/user-attachments/assets/da4a14d6-f3e1-442a-9c1f-53db999b3c56)
