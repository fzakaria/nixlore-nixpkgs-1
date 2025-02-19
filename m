From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Wed, 19 Feb 2025 20:25:39 +0000
Message-ID: <373318.c2669684113@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2669684113
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm not a maintainer of zfs, but this is a 1:1 mapping of a `persistent` option. So I'm wondering, how is this preferable over doing `systemd.timers.<service>.timerConfig.Persistent = true;` yourself?

This is what the module system is for, so that you can do these overrides yourself when needed.
