From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: 1.0.20260329-2 -> 1.0.20260611
Date: Tue, 10 Feb 2026 17:25:14 +0000
Message-ID: <361716.c3879605549@nixpkgs.nixlore.dev>
In-Reply-To: <361716@nixpkgs.nixlore.dev>
References: <361716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361716#issuecomment-3879605549
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream problem with 6.19 kernel: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/issues/138
Maybe we can merge this anyway, because many users need latest amneziawg module (with the new protocol), and can downgrade kernel to 6.18?
