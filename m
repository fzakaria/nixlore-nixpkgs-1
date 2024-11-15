From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.32.06 -> 6.32.08, fix on darwin, move to pkgs/by-name
Date: Fri, 15 Nov 2024 15:30:58 +0000
Message-ID: <355981.rc1844034239@nixpkgs.nixlore.dev>
In-Reply-To: <355981.patch.a32e0aa07ca2@nixpkgs.nixlore.dev>
References: <355981@nixpkgs.nixlore.dev> <355981.patch.a32e0aa07ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355981#discussion_r1844034239
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root5/package.nix b/pkgs/by-name/ro/root5/package.nix
> @@ -1,27 +1,26 @@
> [...]
> -, zlib
> -, libxml2
> -, libxcrypt
> -, lz4
> -, xz
> -, gsl
> -, xxHash
> -, Cocoa

I don't get how you can just get rig of `Cocoa` here. ROOT graphics depends on it. How does this work now? Just a curiosity, if it builds it builds :)
