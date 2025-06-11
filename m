From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {mkcal,lib2geom}: use ctestCheckHook, openmvs: remove redundant check phase
Date: Wed, 11 Jun 2025 07:39:43 +0000
Message-ID: <415713.c2961577110@nixpkgs.nixlore.dev>
In-Reply-To: <415713@nixpkgs.nixlore.dev>
References: <415713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415713#issuecomment-2961577110
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608, thanks!

Hopefully when we are done migrating everything to the hook we could then just transfer that logic to the CMake hook instead. This is just a stopgap to not do too much stuff at once.

> My OCD is utterly unsatisfied with how/where you chose to add ctestCheckHook and the new attributes to the files

There's actually some logic behind that. Some reviewers prefer to sort formals (arguments) according to the order that they are used in the derivation. If you have another preference I'm happy to move code around.
