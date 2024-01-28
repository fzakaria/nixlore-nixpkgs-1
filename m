From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 14:06:43 +0000
Message-ID: <281819.c1913608560@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913608560
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems if systemd-resolved is running, then it will work. But if systemd-resolved is not running, it won't work. (If you are up for it, you could try disabling systemd-resolved and you probably will be able to repro the issue).
