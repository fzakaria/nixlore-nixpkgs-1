From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.trimesh: 4.6.10 -> 4.6.11
Date: Sun, 08 Jun 2025 19:57:55 +0000
Message-ID: <414564.c2954249677@nixpkgs.nixlore.dev>
In-Reply-To: <414564@nixpkgs.nixlore.dev>
References: <414564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414564#issuecomment-2954249677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People often forget to set `self = myOwnPython` when doing `myOwnPython = python3.override { ... }`. In that case `python` will still refer to `python3`.
