From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rootfs-builder` omits `/usr/lib/gcc` directory from FHSEnv
Date: Sun, 15 Dec 2024 12:39:21 +0000
Message-ID: <365267.c2543858005@nixpkgs.nixlore.dev>
In-Reply-To: <365267@nixpkgs.nixlore.dev>
References: <365267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365267#issuecomment-2543858005
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just a nix-locate thing, it has weird interactions with aliases. `libgcc.out` will probably work.
