From: "iainvm" <iainvm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 1.64.8 -> 2.0.0
Date: Mon, 24 Mar 2025 14:23:45 +0000
Message-ID: <392715.c2748308930@nixpkgs.nixlore.dev>
In-Reply-To: <392715@nixpkgs.nixlore.dev>
References: <392715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392715#issuecomment-2748308930
X-GitHub-Login: iainvm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can change it to an empty string and then build the package and the error message will give you the correct hash. You can try that locally and you should get the same hash as the other PR.
> 
> nixpkgs-review is really useful when there are more peer dependencies which might break due to the update.

~Is this just pointing my entire system at the local checked out nixpkgs?
Or is there a way to point something like `nix-shell` at it and run something like `nix-shell -p -- golangci-lint`?~

~A previous PR of mine I took the entire `package.nix` into my OS Config to test out, but I'm curious if there's easier ways~

Scratch that, figured out that I can literally `nix build -A golangci-lint` to build and test the binary. I feel like I should have tried this before asking!
