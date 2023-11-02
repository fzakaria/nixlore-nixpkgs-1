From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert NetworkManager to 1.42.8
Date: Thu, 02 Nov 2023 05:20:42 +0000
Message-ID: <263985.c1790088459@nixpkgs.nixlore.dev>
In-Reply-To: <263985@nixpkgs.nixlore.dev>
References: <263985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263985#issuecomment-1790088459
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 6 is pre-alpha, and requires Qt 6. What do you think about just not restarting NM on activation? That would be an easy workaround we can then always remove.
