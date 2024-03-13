From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 13 Mar 2024 13:42:45 +0000
Message-ID: <293722.c1994437148@nixpkgs.nixlore.dev>
In-Reply-To: <293722@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#issuecomment-1994437148
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting back to me @drupol :) the `nix shell github:NixOS/nixpkgs#clipse` works for me too using `nix shell`, but still unsure why the referenced methods of `nix-env -iA nixos.clipse` and `environment.systemPackages = [ pkgs.clipse ];` does not work for `clipse` when it does work for other nix packages.. 

Thanks also for the documentation you shared just now. I installed `hydra-check` by adding the package to my **systemPackages** array, however when i try to do this with `clipse` I get an error __"error: undefined variable 'clipse'"__ 

I tested with the other new package that @afh referenced in the PR, `kyverno-chainsaw`, and this has the same issue.. As this is also only on the unstable branch I was assuming it's related to that but yeah, I can't see anything else in the docs about this. 

I also have my flake set up to follow the unstable branch already for nixpgs. :thinking: 

Let me know if you have any other thoughts, appreciate you taking the time to look into it.
