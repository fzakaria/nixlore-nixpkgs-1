From: "Cyberavater" <Cyberavater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Tue, 31 Oct 2023 17:00:29 +0000
Message-ID: <264522.c1787620554@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1787620554
X-GitHub-Login: Cyberavater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, after installing only this I can't verify my GPU as I can on Ubuntu after installing from their repo check here
> 
> You need to add `intel-compute-runtime` to `hardware.opengl.extraPackages`. `clinfo` works for me after doing that.

You are correct, I can see my GPU in clinfo after

```nix
hardware.opengl.extraPackages = with pkgs; [
   intel-compute-runtime

  ];
  ```
  
I've only added `intel-compute-runtime` in `hardware.opengl.extraPackages`. Should I have to add any other packages anywhere for my Intel Arc GPU and Integrated Graphics?

Thanks for your help tho.
