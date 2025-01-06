From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix updating resolv.conf when using systemd-resolved
Date: Mon, 06 Jan 2025 12:00:23 +0000
Message-ID: <370971.r2531997123@nixpkgs.nixlore.dev>
In-Reply-To: <370971@nixpkgs.nixlore.dev>
References: <370971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370971#pullrequestreview-2531997123
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested in a NixOS VM with resolved, polkit and dhcpcd: it seems to work fine.
Thank you.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
