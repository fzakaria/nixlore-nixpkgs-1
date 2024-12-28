From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Sat, 28 Dec 2024 09:18:04 +0000
Message-ID: <345590.c2564277785@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2564277785
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found a possible workaround (for bambu-studio which had the same issue):
> 
> ```
> nix --extra-experimental-features "nix-command flakes" run github:thiagokokada/nix-alien -- $(which orca-slicer)
> ```
> 
> `nix-alien` is a tool to automatically resolve missing dependencies. So if you have a simple white screen - this might be a possible workaround.
> 
> I couldn't test it on orca-slicer as at the moment of writing it doesn't even start. But I had the same issue on bambu studio and this solved it. For bambu studio, simply adjust the command

I can confirm this works for orca-slicer for me, but it would be interesting to figure out which dependency is broken...
