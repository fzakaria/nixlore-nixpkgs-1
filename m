From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requesting Electron on darwin
Date: Fri, 22 Nov 2024 16:28:54 +0000
Message-ID: <357731.c2494156460@nixpkgs.nixlore.dev>
In-Reply-To: <357731@nixpkgs.nixlore.dev>
References: <357731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357731#issuecomment-2494156460
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to find why it would use the source one if it wasn't supported.
> 
> Relevant lines I could find:
> 
> https://github.com/NixOS/nixpkgs/blob/9069a281a73b9dcc3234c80418071f6783cace8b/pkgs/top-level/all-packages.nix#L7905
> 
> 
> https://github.com/NixOS/nixpkgs/blob/9069a281a73b9dcc3234c80418071f6783cace8b/pkgs/top-level/all-packages.nix#L2322-L2325
> 
> 
> https://github.com/NixOS/nixpkgs/blob/9069a281a73b9dcc3234c80418071f6783cace8b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L156
> 
> Are you perhaps using an overlay? Or an older release?
> 
> I can run `sudo nix build nixpkgs#element-desktop --system aarch64-darwin` on linux to get the successfully built element-desktop package for darwin. The fact that I can do this means it's already cached, so it should build fine on darwin.

Well because your on Linux nix still recognises that your still on Linux even if you build it from there, if you were on a actual Darwin machine it would be different.
