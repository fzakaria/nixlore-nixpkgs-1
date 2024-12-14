From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kernel updates for 2024-12-09
Date: Sat, 14 Dec 2024 09:18:51 +0000
Message-ID: <363839.c2543019674@nixpkgs.nixlore.dev>
In-Reply-To: <363839@nixpkgs.nixlore.dev>
References: <363839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363839#issuecomment-2543019674
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected the non-functioning of cloud-hypervisor to this minor linux bump, in https://github.com/astro/microvm.nix/issues/312#issuecomment-2543017324.
