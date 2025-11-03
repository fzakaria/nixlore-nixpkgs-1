From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: proton-ge
Date: Mon, 03 Nov 2025 10:13:36 +0000
Message-ID: <389657.c3479786863@nixpkgs.nixlore.dev>
In-Reply-To: <389657@nixpkgs.nixlore.dev>
References: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657#issuecomment-3479786863
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so you don't need Proton in its entirety, just the Wine build. Proton is the bundle of that Wine fork and other libraries.

This existed "officially" for GE, and with instructions on how to package it, it was called wine-ge and later disposed of, in favor of UMU. This thread is about proton-ge and not wine-ge.

Again, if you want **proton**-ge, to run it inside Steam or UMU, as a Proton should be run. It makes little to no sense to build it with Nix against Nixpkgs as it won't be run and shouldn't be run against Nixpkgs' libraries but Steam Runtime's libraries.

Now wine-ge, even though it doesn't exists officially anymore, is a totally different story, one for another thread.
