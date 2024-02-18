From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Sun, 18 Feb 2024 13:33:40 +0000
Message-ID: <289751.c1951327786@nixpkgs.nixlore.dev>
In-Reply-To: <289751@nixpkgs.nixlore.dev>
References: <289751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751#issuecomment-1951327786
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing a mostly similar one here https://github.com/NixOS/nixpkgs/pull/289526
it doesn't use darwin.callPackage and uses the normal callPackage
I'm testing right now that this works on x86_64-darwin.
It also doesn't apply the patch as I couldn't figure out what the patch was for actually.
I'm indifferent to which one gets merged.
