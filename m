From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: out-of-your-element
Date: Sun, 10 Mar 2024 21:19:22 +0000
Message-ID: <291727.c1987366039@nixpkgs.nixlore.dev>
In-Reply-To: <291727@nixpkgs.nixlore.dev>
References: <291727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291727#issuecomment-1987366039
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had a quick stab at it today, and found yet another reason for hating npm tooling... Npm2nix tooling got stuck on the sharp/vips dependency. Yarn would probably beat npm in terms of nix tooling, but that is not a simple enough change to be easily done for packaging. As to nix-specific issues: If i am not mistaken, the discord token needs to be written to a config file. Can one provide paths to that config file e.g. by command line flag when starting the appservice? That would be helpful to allow actually encrypting the token properly.
