From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Thu, 14 Dec 2023 21:30:53 +0000
Message-ID: <273761.c1856654681@nixpkgs.nixlore.dev>
In-Reply-To: <273761@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#issuecomment-1856654681
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moreover, the [currently-recommended approach](https://nixos.org/manual/nixos/unstable/#sec-settings-options) would be to have `openrazer.settings` be a Nix representation of the config file, which can be populated from other options.

Im not sure how much work that would be to implement given the requirement for bools to be in the python format (`toPyBoolStr = b: if b then "True" else "False"`) outside of making those fields be strings in Nix instead of bools. Should that be attempted in a separate PR, and I can implement your first suggestion in this PR? @nbraud
