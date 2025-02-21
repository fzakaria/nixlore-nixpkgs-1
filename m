From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: prefer environment cargo
Date: Fri, 21 Feb 2025 22:06:47 +0000
Message-ID: <384044.c2675642687@nixpkgs.nixlore.dev>
In-Reply-To: <384044@nixpkgs.nixlore.dev>
References: <384044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384044#issuecomment-2675642687
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing the MRE again shows the patch works:
```
$ ./result/bin/crate2nix generate -f ./rust-mre/Cargo.toml -o ./rust-mre/Cargo.nix
Generated ./rust-mre/Cargo.nix successfully.
```
