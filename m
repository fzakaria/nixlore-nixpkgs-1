From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 6.1 -> 6.6
Date: Tue, 27 Feb 2024 13:40:00 +0000
Message-ID: <285845.c1966574412@nixpkgs.nixlore.dev>
In-Reply-To: <285845@nixpkgs.nixlore.dev>
References: <285845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285845#issuecomment-1966574412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspected we should've checked -small before merging.  This broke `nixosTests.nfs3.simple`
https://hydra.nixos.org/build/251337696
