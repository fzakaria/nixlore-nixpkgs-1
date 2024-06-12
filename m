From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Wed, 12 Jun 2024 05:03:16 +0000
Message-ID: <317840.c2162111080@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2162111080
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried building the module with some different configuration.nix w/ `nixos-rebuild build-vm --fast -I nixos-config=./configuration.nix -I nixpkgs=nixpkgs --show-trace` and fix some typo.

Since there isn't much feedback from the original maintainer, @NickCao Would you be able to take another quick look about the changes here? Since it involves some module changes, I am not sure if I should add some extra docs etc. 
Any advise would be appreciated.
