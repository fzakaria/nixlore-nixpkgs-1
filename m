From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts: M+ font package containing invalid character
Date: Wed, 30 Apr 2025 12:01:55 +0000
Message-ID: <402922.c2841753022@nixpkgs.nixlore.dev>
In-Reply-To: <402922@nixpkgs.nixlore.dev>
References: <402922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402922#issuecomment-2841753022
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was about to open an issue for this too. I tried wrapping the package name with "" but it did not work at all... so I guess I will swap to manual .ttf installation until the package name gets fixed.
> 
> Are you sure? I added this line to a local registry:
> 
> "m+" = pkgs.nerd-fonts."m+";
> 
> and ran
> 
> nix build .#m+ --no-link --print-out-paths
> 
> It just did well.

Alright escaping with double quote is working. I don't know why I tried to escape it yesterday, and it doesn't work, maybe I was too sleepy.

But do you suggest that naming package `m+` is more reasonable than `mplus`?
