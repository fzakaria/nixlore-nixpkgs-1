From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Wed, 04 Dec 2024 12:08:27 +0000
Message-ID: <323355.c2517167307@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2517167307
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boustanihani: The package is available in nixos-24.11 and later. If you get that error you are probably using a too old nixpkgs, or have some kind of configuration issue (e.g. forgetting `with pkgs;`?).
