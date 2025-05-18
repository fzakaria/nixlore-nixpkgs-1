From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtesseract from Hydra is unsigned on Darwin
Date: Sun, 18 May 2025 23:35:48 +0000
Message-ID: <266778.c2889276694@nixpkgs.nixlore.dev>
In-Reply-To: <266778@nixpkgs.nixlore.dev>
References: <266778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266778#issuecomment-2889276694
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you recall how this was fixed? Was it specific to libtesseract? [I'm occasionally seeing libxml2 and xz produce binaries with broken code signatures](https://github.com/NixOS/nixpkgs/issues/293685#issuecomment-2889257692). I'm not sure if this is something specific to these derivations or a more general issue.

Ah, I think it was fixed by https://github.com/NixOS/nixpkgs/pull/352788.
