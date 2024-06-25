From: "A1029384756" <A1029384756@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Odin compiler is broken
Date: Tue, 25 Jun 2024 17:00:07 +0000
Message-ID: <322444.c2189471935@nixpkgs.nixlore.dev>
In-Reply-To: <322444@nixpkgs.nixlore.dev>
References: <322444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322444#issuecomment-2189471935
X-GitHub-Login: A1029384756
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some investigation, this is not tied to the recent LLVM version update (tested on 17 - what the `nix-shell` is using and 13 - what was used previously) or the release build, going to require some additional digging into the rest of the package
