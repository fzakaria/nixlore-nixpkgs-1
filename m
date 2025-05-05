From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Mon, 05 May 2025 10:54:27 +0000
Message-ID: <403721.rc2073232678@nixpkgs.nixlore.dev>
In-Reply-To: <403721.rc2072102392@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.rc2072102392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2073232678
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I gave option 2 a shot and came up with a working solution.
However, I am not happy with the 17 hashes now being in `package.nix` and the 16 hashes in `all-packages.nix`. It just feels all over the place.
