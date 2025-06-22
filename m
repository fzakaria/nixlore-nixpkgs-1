From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Sun, 22 Jun 2025 10:08:22 +0000
Message-ID: <418646.c2994098022@nixpkgs.nixlore.dev>
In-Reply-To: <418646@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#issuecomment-2994098022
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deleted the test/*.bmp postInstall line.

This causes the testtray binary to complain about missing assets. The intention was to eventually throw that stuff into VM tests, for which installing the test assets might have made sense.
