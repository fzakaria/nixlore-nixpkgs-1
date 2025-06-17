From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 15:44:28 +0000
Message-ID: <414495.c2980887118@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2980887118
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix purely in elm-compiler: https://github.com/bmillwood/elm-compiler/commit/c8ca5e14650a77446a6577eb356ddd09c3928bac

I tested that a previously-failing `elm install` was able to go ahead with the binary compiled from this branch. I haven't yet gone so far as to make this version of `elm` the one I use daily. I'm perhaps still hoping that @supermario will get hold of Evan and get this sorted on the server side.
