From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Fri, 27 Dec 2024 00:08:30 +0000
Message-ID: <351002.c2563183156@nixpkgs.nixlore.dev>
In-Reply-To: <351002@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#issuecomment-2563183156
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could also fix https://github.com/NixOS/nixpkgs/issues/103106 here? From what I understand, it should be enough to bump `zramswap.memoryPercent` to 150-200.

https://unix.stackexchange.com/questions/594817/why-does-zram-occupy-much-more-memory-compared-to-its-compressed-value/596929#596929
