From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl fails to precompile / Graphics wont work
Date: Fri, 25 Oct 2024 15:49:29 +0000
Message-ID: <350790.c2438177713@nixpkgs.nixlore.dev>
In-Reply-To: <350790@nixpkgs.nixlore.dev>
References: <350790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350790#issuecomment-2438177713
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually just got it to work (on the `release-24.05 branch`) by running this command from the [NixOS wiki](https://nixos.wiki/wiki/OpenGL) before the `nix-shell` command:
> 
> ```
> export LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib"
> ```
> 
> (after confirming I had working OpenGL using `glxinfo`/`glxgears`)
> 
> I believe it was once suggested that we add this environment variable in `julia.withPackages` unconditionally.

I have tried this (on unstable branch), it does not work for me.
