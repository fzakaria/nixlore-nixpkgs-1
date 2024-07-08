From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 00:06:30 +0000
Message-ID: <324124.c2212632213@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2212632213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe to understand the distinction between `checkPhase` and `installCheckPhase` in the meaning of the stdenv chapter in the manual. What I don't understand is why Python adopted one over the other, and what the motivation and benefit of rolling that decision back is.

This decision seems to date back to [2009](https://github.com/nixos/nixpkgs/commit/4a4f864c6f687e2ca73111ce0ccc86bd7f870ba1).
