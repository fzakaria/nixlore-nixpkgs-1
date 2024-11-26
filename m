From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.11.0 -> 6.12.0
Date: Tue, 26 Nov 2024 19:17:40 +0000
Message-ID: <357483.c2501739598@nixpkgs.nixlore.dev>
In-Reply-To: <357483@nixpkgs.nixlore.dev>
References: <357483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357483#issuecomment-2501739598
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two of the patches are still necessary to build for musl with GCC 14 (and with older compilers to fix likely runtime errors).  Fix is https://github.com/NixOS/nixpkgs/pull/359372.
