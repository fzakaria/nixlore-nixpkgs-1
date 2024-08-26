From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network: run DHCP in the background to increase its resiliency
Date: Mon, 26 Aug 2024 17:17:19 +0000
Message-ID: <307035.c2310688364@nixpkgs.nixlore.dev>
In-Reply-To: <307035@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035#issuecomment-2310688364
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I run it on all my systems too, and it seems ok. The only minor issue is that the DHCP messages may show up on the screen while the user is entering the password. It doesn't cause any issue, but it may be disconcerting to the user. I am not aware of any solution though, other than suppressing all DHCP output to the screen, which seems worse than doing nothing.
