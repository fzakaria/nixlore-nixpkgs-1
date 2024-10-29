From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Tue, 29 Oct 2024 19:29:31 +0000
Message-ID: <345260.c2445150312@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#issuecomment-2445150312
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now built all direct reverse dependencies (by grepping for postgresql and building those packages) and found only one breaking package which I fixed (`kore`) by pinning to postgresql v16.

This should be good from my side.
