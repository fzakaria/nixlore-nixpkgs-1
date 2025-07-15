From: "kilisei" <kilisei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Tue, 15 Jul 2025 23:39:49 +0000
Message-ID: <425323.c3076076484@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3076076484
X-GitHub-Login: kilisei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks a lot for your help! [@limwa](https://github.com/limwa) i ended up settling on replacing jdk8 with openjdk8-bootstrap (temurin-bin) with
> 
> nixpkgs.overlays = [
>   (final: prev: {
>     jdk8 = final.openjdk8-bootstrap;
>   })
> ];
> 
> as that seems to get minecraft beta to launch and work fine afaict and nix didn't complain. btw you actually missed a } before ) so using just your snippet failed with a syntax error otherwise it's perfect
> 
> and thanks for explaining [@magneticflux-](https://github.com/magneticflux-) and sorry about my silliness

Thanks this worked for me
