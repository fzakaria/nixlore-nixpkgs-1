From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: drop nvidia-vaapi-driver from 32bit drivers
Date: Sun, 28 Jul 2024 03:08:10 +0000
Message-ID: <330455.r2203258087@nixpkgs.nixlore.dev>
In-Reply-To: <330455@nixpkgs.nixlore.dev>
References: <330455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330455#pullrequestreview-2203258087
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> `nvidia-vaapi-driver` is designed to work with Firefox specifically.

> We don't really support i686 standalone anyway, so there is no real point.

Good points.

Though it still seems to me that making `extraPackages32` conditional wouldn't hurt, and could potentially help. But considering that this change is exceedingly unlikely to negatively affect anyone, I now approve.

Reviewed-by: abysssol <abysssol@users.noreply.github.com>
