From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Sat, 07 Jun 2025 22:17:08 +0000
Message-ID: <414065.c2953153873@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#issuecomment-2953153873
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this supposed to be available now? I tried `nix flake update` and then `sudo darwin-rebuild switch` but I still get the same error?
> 
> Same as @sarahec; or if you can't wait, use the master branch of nixpkgs i.e. `nixpkgs.url = "github:NixOS/nixpkgs";` instead of `NixOS/nixpkgs/nixpkgs-unstable`

Sorry just for my understanding, isn't unstable the latest branch? What is the difference between unstable and master?
