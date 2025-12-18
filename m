From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Thu, 18 Dec 2025 21:23:21 +0000
Message-ID: <393891.c3672303231@nixpkgs.nixlore.dev>
In-Reply-To: <393891@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#issuecomment-3672303231
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this could work? but I'm pretty unsure, I don't know if symlinkJoin is okay for a "passthrough" derivation. One thing I'd at least do is move the innerDrv to an unwrapped.nix to make readability better in my opinion. Other than that it looks okay, I can't test functionality right now though.
