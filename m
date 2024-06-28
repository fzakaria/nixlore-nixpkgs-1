From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 28 Jun 2024 17:22:36 +0000
Message-ID: <319853.c2197362017@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2197362017
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow this got fixed after I rebooted, cleaned up my nix store and the eval cache. Closing. (Should I suspect Nix store corruption?!)

<small>not sure if im dying of shame, exhaustion or impostor syndrome now. Fixing problems by rebooting and cache-busting sometimes feels like a cargo cult, and I've come to expect it to *not* work on NixOS usually, but here it somehow made a difference.</small>
