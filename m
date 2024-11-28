From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration: Better handling of socket-activated units
Date: Thu, 28 Nov 2024 13:51:15 +0000
Message-ID: <359724.c2506175927@nixpkgs.nixlore.dev>
In-Reply-To: <359724@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724#issuecomment-2506175927
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this doesn't 100% entirely resolve the issue: While on one machine, explicitly starting udevd & networkd again did allow the switch to go through without issue, on another, the original problem occurred: tailscale0 turned pending (from unmanaged).

Maybe the logic around stopping/starting these critical services is wrong entirely?
