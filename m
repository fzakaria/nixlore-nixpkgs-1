From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:42:42 +0000
Message-ID: <323717.c2199283237@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199283237
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could use the same logic to say the ability to specify flake inputs, or the ability of flakes to have multiple outputs, make them non-deterministic.

No, because flakes have a lockfile including `narHash`es of all inputs. The entire config is self-contained, which is not the case with your new CLI flags.

> @eclairevoyant I would also appreciate if you could, instead of only criticizing the proposal,

I'm criticising the choice to make NixOS actively worse to use for everyone to suit your individual usecase.

> 1\. Specifically, to inject information that is available globally to all modules in the configuration, such as the name of the machine being configured

Which was answered above.

> 2\. More generally, a way to parametrize NixOS configurations that doesn't have the problems of the listed alternatives.

Which I already addressed, point-by-point.
