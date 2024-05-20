From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Mon, 20 May 2024 16:21:37 +0000
Message-ID: <313144.c2120780984@nixpkgs.nixlore.dev>
In-Reply-To: <313144@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#issuecomment-2120780984
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> chances are pretty slim anyone depends on importing these from `lib.strings` and using them on lists, honestly

You'd be surprised what people do, especially accidentally, since nix lacks robust static analysis
