From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux/common-config: enable IPsec over TCP
Date: Fri, 21 Jun 2024 06:33:47 +0000
Message-ID: <321320.c2182097972@nixpkgs.nixlore.dev>
In-Reply-To: <321320@nixpkgs.nixlore.dev>
References: <321320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321320#issuecomment-2182097972
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature should have been supported since v5.8 (https://github.com/torvalds/linux/commit/e27cca96cd68fa2c6814c90f9a1cfd36bb68c593, https://github.com/torvalds/linux/commit/26333c37fc285e7372f1b9461f3ae0ba3dc699c9).
There seems to be some really old kernels still availble in nixpkgs (4.x, 5.4), so I've added a guard.
