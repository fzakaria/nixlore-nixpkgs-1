From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Sun, 23 Jun 2024 17:06:47 +0000
Message-ID: <316431.c2185158546@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2185158546
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and you can mark this package as `unfreeRedistributable` ([“Any such service or product may be shared and distributed freely, provided the TJ Group is identified as the original copyright holder.”](https://tigerjython.ch/en/legal/terms)) to get nixos.org to cache it, so I think that’s a far preferable solution.

AFAICT unfreeRedistributable packages are not built on hydra...
https://github.com/NixOS/nixpkgs/issues/83884
