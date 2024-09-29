From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deck: 1.40.2 -> 1.40.3
Date: Sun, 29 Sep 2024 04:09:55 +0000
Message-ID: <345095.c2381099076@nixpkgs.nixlore.dev>
In-Reply-To: <345095@nixpkgs.nixlore.dev>
References: <345095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345095#issuecomment-2381099076
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liyangau Currently only update bot's PR can be merged by nixpkgs-merge-bot. define it in all-packages.nix is better I think because people can override it by `buildGoModule = xxx` instead of `buildGo123Module = xxx`. It will be helpful if we update it.
