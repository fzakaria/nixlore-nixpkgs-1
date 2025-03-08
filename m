From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls: 0.13.0 -> 0.14.0
Date: Sat, 08 Mar 2025 14:22:10 +0000
Message-ID: <387924.c2708307376@nixpkgs.nixlore.dev>
In-Reply-To: <387924@nixpkgs.nixlore.dev>
References: <387924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387924#issuecomment-2708307376
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag doesn't exist anymore, and, apparently, [this piece](https://github.com/zigtools/zls/blob/0.14.0/build.zig#L114-L126) of the build setup is done automatically now:

https://github.com/NixOS/nixpkgs/blob/28d8ce6f8dd293962aa38a9e8a175224501f7fd4/pkgs/by-name/zl/zls/package.nix#L21-L23
