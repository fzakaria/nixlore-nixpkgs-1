From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart broken when emulating aarch64
Date: Wed, 15 May 2024 18:37:18 +0000
Message-ID: <311978.c2113204883@nixpkgs.nixlore.dev>
In-Reply-To: <311978@nixpkgs.nixlore.dev>
References: <311978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311978#issuecomment-2113204883
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I can solve the initial problem which led me to this bug using cross compiling (but requires a lot of building). Will leave open, but this is a qemu bug, not a nixpkgs bug.
