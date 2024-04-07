From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: 1.0.1 -> 1.2.1
Date: Sun, 07 Apr 2024 03:03:27 +0000
Message-ID: <301304.c2041288834@nixpkgs.nixlore.dev>
In-Reply-To: <301304@nixpkgs.nixlore.dev>
References: <301304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301304#issuecomment-2041288834
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and ran this locally to confirm that the binary still works.

@calavera Nix sandboxing prevents tests from accessing the network. All of those tests make requests to github to try and download https://github.com/cargo-lambda/default-template/archive/refs/heads/main.zip.

@ederoyd46 Others usually ask me to squash and follow the [commit convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) `cargo-lambda: 1.0.1 -> 1.2.0`.
