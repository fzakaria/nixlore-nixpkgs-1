From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Sun, 28 Jul 2024 17:46:59 +0000
Message-ID: <328229.c2254593055@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2254593055
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I _didn't_ want to use `NIX_DEBUG`, since using that changes the derivation, making it impractical for "passive viewing".
> 
> Couldn't we turn this into some sort of impure env var that trusted users would be allowed to pass into the sandbox?

+1 from me on this, I always felt it weird having to change a derivation to get extra debug output. This basically makes debugging stdenv impossible (at least on darwin).
