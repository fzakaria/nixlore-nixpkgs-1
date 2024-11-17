From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 16:09:54 +0000
Message-ID: <352277.c2481337187@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2481337187
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://gist.github.com/PerchunPak/0fcc2213d18046caba4f1713bbd678d6

That's what the linked PR is for, btw. Enabling checkPhase breaks a few of the plugins that are using custom `busted` checkPhases with `nativeCheckInputs`. I pulled it out of here and made a new PR https://github.com/NixOS/nixpkgs/pull/356736 for those changes. Since it isn't dependent on this and can target master. I'm also considering moving the add missing dependencies commit to a separate master PR.
