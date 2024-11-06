From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythone312.proxmoxer
Date: Wed, 06 Nov 2024 11:54:21 +0000
Message-ID: <353441.c2459551359@nixpkgs.nixlore.dev>
In-Reply-To: <353441@nixpkgs.nixlore.dev>
References: <353441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353441#issuecomment-2459551359
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Thanks for checking. 
I just run `nix flake update` and rebuilt and both cases are building fine now.

Whatever the root cause was it was fixed recently because I'm pretty sure I re-added the failing components and tried to rebuild and it still failed only one or two days ago.
