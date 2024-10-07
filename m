From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 110.95 -> 110.99.6.1
Date: Mon, 07 Oct 2024 22:50:18 +0000
Message-ID: <329975.c2398061148@nixpkgs.nixlore.dev>
In-Reply-To: <329975@nixpkgs.nixlore.dev>
References: <329975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329975#issuecomment-2398061148
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got verbal confirmation that this will be fixed in the next upstream release. I think it doesn't make sense to implement the patch in Nix since it cannot be done via `patch`, especially since it already exists in the current nixpkgs version.
