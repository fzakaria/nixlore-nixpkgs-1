From: "Neurofibromin" <Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Sat, 07 Jun 2025 21:58:51 +0000
Message-ID: <414760.c2953142831@nixpkgs.nixlore.dev>
In-Reply-To: <414760@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#issuecomment-2953142831
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs and thank you for your contribution!
> 
> I have some comments regarding your derivation. Also I have some concerns that the package is too niche currently (0 stars, 0 issues, first commit last week). I cannot draw an ultimate conclusion on this, someone else will have to do this. This is not meant to discourage you, on contrary, we value new contributors! But nixpkgs also has to remain maintainable and as such has setup [contribution guidelines for adding new packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libvlcpp/package.nix).
> 
> One suggestion from my side is to add a `default.nix` or `flake.nix` in your repository to ease installation without inclusion in nixpkgs. If you attract more users, an addition could of course be reconsidered.
> 
> But let's wait for a second opinion on this.

Thanks a lot for the feedback! I will make the changes you have recommended.

About the size and reach of the project: yes, the project is new, but in theory I don't think it is very niche. I understand if you think it is too small (for now :) ) to be included in nixpkgs.
