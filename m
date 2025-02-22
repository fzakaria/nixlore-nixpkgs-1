From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: prefer environment cargo
Date: Sat, 22 Feb 2025 18:41:19 +0000
Message-ID: <384044.c2676345146@nixpkgs.nixlore.dev>
In-Reply-To: <384044@nixpkgs.nixlore.dev>
References: <384044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384044#issuecomment-2676345146
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Defelo Thanks! You might also be interested in https://github.com/nix-community/crate2nix/pull/390 in case you used the IFD approach, as crate2nix will use try to use `cargo` from `nixpkgs` (instead of your overlayed / environment cargo), which will fail to extract the necessary metadata due to the same version difference issue.
