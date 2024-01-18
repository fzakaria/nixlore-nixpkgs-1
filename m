From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode is unable to change the processor scheduler
Date: Thu, 18 Jan 2024 22:23:53 +0000
Message-ID: <280976.c1899315891@nixpkgs.nixlore.dev>
In-Reply-To: <280976@nixpkgs.nixlore.dev>
References: <280976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280976#issuecomment-1899315891
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream change since 1.8, you need to add yourself to the `gamemode` group to change the processor scheduler.

See:
- https://github.com/FeralInteractive/gamemode/issues/452
- https://github.com/FeralInteractive/gamemode/pull/375
