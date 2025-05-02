From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Fri, 02 May 2025 20:45:03 +0000
Message-ID: <403721.rc2072132143@nixpkgs.nixlore.dev>
In-Reply-To: <403721.rc2072102392@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.rc2072102392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2072132143
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I had a look  at `all-packages.nix` and no other derivation does a `callPackages` with the files being in by-name. I am tending to option 2 but want to hear opinions from the other maintainers. (Which I still have to manually ping, I hope its because of the move not being recognized by the codeowners check doing the review requests)
