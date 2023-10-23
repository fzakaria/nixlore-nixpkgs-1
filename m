From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3-wrapper: Fix paths
Date: Mon, 23 Oct 2023 15:01:44 +0000
Message-ID: <262939.c1775406773@nixpkgs.nixlore.dev>
In-Reply-To: <262939@nixpkgs.nixlore.dev>
References: <262939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262939#issuecomment-1775406773
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `NIXPKGS_ALLOW_UNFREE=1 nix build -f. quake3demo` used to build and now it does not anymore.

`git bisect` says it was broken by commit dbcc734bbd3bd1ef1f3cee11aa72452d498db745 `ioquake3: cleanup`. That was https://github.com/NixOS/nixpkgs/pull/250100

/cc @drupol
