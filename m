From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal
Date: Mon, 19 Aug 2024 00:03:30 +0000
Message-ID: <335612.c2295444230@nixpkgs.nixlore.dev>
In-Reply-To: <335612@nixpkgs.nixlore.dev>
References: <335612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335612#issuecomment-2295444230
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant It is caused by reading /proc/cmdline. It's confusing. Maybe it was an unreduciable build.
