From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Tue, 02 Jul 2024 09:53:27 +0000
Message-ID: <307074.c2202597587@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#issuecomment-2202597587
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Into which of these three should I put adding the commit for module to services list? (Or should it be a fourth commit?)

Create a commit for each logical unit, see the relevant documentation:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions

There's also a ton of examples you can learn from:
https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%228.has%3A+module+%28new%29%22+is%3Amerged
