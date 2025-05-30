From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Fri, 30 May 2025 12:27:25 +0000
Message-ID: <389211.c2922264164@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2922264164
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building this config with the lkl update now applied here https://github.com/pillowtrucker/computer-nixos/blob/master/configuration.nix#L341
The build with the flake.lock from that repo fails without the new lkl. 
I don't think the deps are dubious, they're just not transparent.
