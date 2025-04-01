From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:55:45 +0000
Message-ID: <395287.c2770775067@nixpkgs.nixlore.dev>
In-Reply-To: <395287@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#issuecomment-2770775067
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Function called without required argument "dateutil" at ormsgpack/default.nix:13,
> did you mean "dateutils"?

@sigmagnificent I realized I needed python3Packages.python-dateutil
