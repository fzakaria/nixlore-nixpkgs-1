From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmobar: mutually recursive outputs with znver3 cpu microarch enabled and llvm backend
Date: Mon, 22 Sep 2025 20:18:10 +0000
Message-ID: <414362.c3321345034@nixpkgs.nixlore.dev>
In-Reply-To: <414362@nixpkgs.nixlore.dev>
References: <414362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414362#issuecomment-3321345034
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look at the wherefrom-compat failure. Thanks for the ping!

It should be pretty safe to disable the checkPhase though, since this library is just a very lightweight compat shim over the builtin
