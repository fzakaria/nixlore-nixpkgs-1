From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: addon signing and sideloading fixes
Date: Sat, 17 Feb 2024 17:26:00 +0000
Message-ID: <269817.c1950262522@nixpkgs.nixlore.dev>
In-Reply-To: <269817@nixpkgs.nixlore.dev>
References: <269817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269817#issuecomment-1950262522
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how might one use this?

https://nixos.org/manual/nixpkgs/unstable/#build-wrapped-firefox-with-extensions-and-policies

You need to wrap Firefox ESR, regular Firefox will not work.
