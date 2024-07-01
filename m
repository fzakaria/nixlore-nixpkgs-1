From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:49:21 +0000
Message-ID: <323717.c2199290125@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199290125
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, because flakes have a lockfile including `narHash`es of all inputs. The entire config is self-contained, which is not the case with your new CLI flags.

And what about `--override-input`?


> I'm criticising the choice to make NixOS actively worse to use for everyone to suit your individual usecase.

You are being unreasonably hostile.
1. I don't see how a new option, which you don't need to use, will make NixOS worse for anyone, let alone everyone.
2. It is not just my use case.

> Which was answered above.

If you're referring to the suggestion to use `_module.args`, then I've already pointed out that it has the same problems as one of the other alternatives I've already listed.
