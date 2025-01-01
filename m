From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Wed, 01 Jan 2025 16:52:10 +0000
Message-ID: <369997.c2567076613@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-2567076613
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could use devShells per project with different python versions instead.

I'm not super familiar with nix workflows yet, but from a quick glance this appears to be a good solution for my problem. I'll definitely look more into this later, thanks!

Still, it would make some workflows easier, especially for beginners like me, if e.g. `python3.9` and `python3.12` could be installed at once in the default shell.
