From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop workarounds for cargo --frozen
Date: Sat, 18 May 2024 20:49:38 +0000
Message-ID: <312639.c2118999698@nixpkgs.nixlore.dev>
In-Reply-To: <312639@nixpkgs.nixlore.dev>
References: <312639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312639#issuecomment-2118999698
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `pkgs/development/compilers/rust/cargo-auditable.nix` was the only change causing a massive rebuild. So I ran nixpkgs-review on the change with that reverted. Everything seemed good overall. The long tail is still running but it seems that all of the directly affected packages are fine.

- `python3Packages.cirq-rigetti` still failing
