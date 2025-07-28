From: "nebulorum" <nebulorum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Mon, 28 Jul 2025 12:49:36 +0000
Message-ID: <370710.c3127085897@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3127085897
X-GitHub-Login: nebulorum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've moved the flake to my ARM fork: https://github.com/xieve/automatic-ripping-machine/tree/main/nixos
> 
> If you want to use it, add the repo as an input like this:
> 
> automatic-ripping-machine.url = "github:xieve/automatic-ripping-machine/main?dir=nixos";
> and import it by adding `automatic-ripping-machine.nixosModules.default` to your modules.

Thanks a lot for the change. I can confirm it worked (using you dot file `automatic-ripping-machine.nix`). Also the flake.lock is much cleaner. Question to you think your A.R.M. fork will eventually get merged?
