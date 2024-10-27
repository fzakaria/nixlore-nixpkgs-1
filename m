From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: init
Date: Sun, 27 Oct 2024 12:06:10 +0000
Message-ID: <349489.c2439987466@nixpkgs.nixlore.dev>
In-Reply-To: <349489@nixpkgs.nixlore.dev>
References: <349489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349489#issuecomment-2439987466
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp It would've been nice if you'd have given upstream a heads-up before opening this PR, since this breaks the configs of everyone currently using the KMonad flake (lots of options being defines twice)

Right, I never used the upstream module, so I forgot about that.

It should suffice to add a `disabledModules` to the upstream module to avoid the conflicts.
