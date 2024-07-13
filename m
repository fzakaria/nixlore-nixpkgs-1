From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 18:08:03 +0000
Message-ID: <307880.c2227035120@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#issuecomment-2227035120
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood This PR includes a follow up to https://github.com/NixOS/nixpkgs/pull/326703. dwarfdump is being added to darwin.binutils, so I have updated the .NET build to drop the special handling of dwarfdump.

The change looks good, but `dwarfdump` needs to be the LLVM version, not the libdwarf version.  I think that's probably the case, but I wanted to double-check.  I would do it myself, but it will take quite a long time to build even just binutils.
