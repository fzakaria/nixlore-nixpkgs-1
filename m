From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sat, 05 Apr 2025 16:34:37 +0000
Message-ID: <395817.c2780917293@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2780917293
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you merge the other PR without this one, Hydra is now building `cosmic-comp` twice (four times if you consider all architectures, and eight times if the module ends up in the 25.05 release as-is).

That's primarily why I am personally in favour of this PR. If we can add xwayland support by adding the xwayland package to `environment.systemPackages`, then the toggle technically isn't even needed. 🤷🏻‍♂️
