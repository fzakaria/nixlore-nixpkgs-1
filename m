From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Sun, 28 Jul 2024 10:14:55 +0000
Message-ID: <314998.r2203451372@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#pullrequestreview-2203451372
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking good!

I don't really like how complicated all the option defaults are becoming — I think it would be better to just set them in the qemu-utils/qemu-user expressions in all-packages.nix rather than having this layer of indirection and complicated expressions in the package, but that problem predates this PR so it doesn't need to be fixed here.
