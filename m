From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: harden systemd service
Date: Mon, 28 Apr 2025 12:48:17 +0000
Message-ID: <401992.r2799179096@nixpkgs.nixlore.dev>
In-Reply-To: <401992@nixpkgs.nixlore.dev>
References: <401992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401992#pullrequestreview-2799179096
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't know how to run it without root.

It did solve some problems, so it can be merged now especially when it comes to security problem.

The problems are it tries to use user's home as config path. So we should found a way that permitted it use .local/share/io.github.clash-verge-rev.clash-verge-rev.

Reviewed-by: Bot-wxt1221 <Bot-wxt1221@users.noreply.github.com>
