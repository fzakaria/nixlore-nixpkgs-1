From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.05] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 17:02:00 +0000
Message-ID: <338843.c2323426174@nixpkgs.nixlore.dev>
In-Reply-To: <338843@nixpkgs.nixlore.dev>
References: <338843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338843#issuecomment-2323426174
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I just messed up the backport :)

Result of `nixpkgs-review pr 338843` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages built:

- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.matrix
- matrix-commander
- matrix-commander.dist
- maubot (python311Packages.maubot)
- maubot.dist (python311Packages.maubot.dist)
- mautrix-facebook
- mautrix-facebook.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.mautrix (python311Packages.mautrix-appservice)
- python311Packages.mautrix.dist (python311Packages.mautrix-appservice.dist)
- python311Packages.zulip
- python311Packages.zulip.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.mautrix (python312Packages.mautrix-appservice)
- python312Packages.mautrix.dist (python312Packages.mautrix-appservice.dist)
- python312Packages.zulip
- python312Packages.zulip.dist
- visidata
- visidata.dist
- weechatScripts.weechat-matrix
- zulip-term
- zulip-term.dist
