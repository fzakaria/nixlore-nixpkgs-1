From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook is incomplete
Date: Mon, 05 Feb 2024 01:15:01 +0000
Message-ID: <282749.c1926046748@nixpkgs.nixlore.dev>
In-Reply-To: <282749@nixpkgs.nixlore.dev>
References: <282749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282749#issuecomment-1926046748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting `appendRunpaths` will patch all shared objects
https://github.com/NixOS/nixpkgs/blob/7547f5c05a7807aa5036ae5e3476f782d8df53ab/pkgs/development/tools/nwjs/default.nix#L112-L112
however, it could be improved to just take an array and not require `lib.makeLibraryPath` or similar.
