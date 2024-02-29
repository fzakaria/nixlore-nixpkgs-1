From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron cross-compilation failed
Date: Thu, 29 Feb 2024 16:58:25 +0000
Message-ID: <292346.c1971567335@nixpkgs.nixlore.dev>
In-Reply-To: <292346@nixpkgs.nixlore.dev>
References: <292346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292346#issuecomment-1971567335
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange I have some time to check/debug, but like to have some hinting as well (some parts of process of chromium/electron build looks pretty cryptic). And yes, full build of electron take ~12 hours for me (using 16-20 cores).

I'll meanwhile check what prevent cross build on master (some depends failed to cross-build -- `binlore` and `yallback`, would go fix them to check if problems affect master or not)
