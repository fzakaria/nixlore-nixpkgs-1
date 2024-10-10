From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.10.9-zen1 -> 6.11.2-zen1; linuxKernel.kernels.linux_lqx: 6.10.9-lqx1 -> 6.11.2-lqx1
Date: Thu, 10 Oct 2024 15:41:04 +0000
Message-ID: <347734.c2405466659@nixpkgs.nixlore.dev>
In-Reply-To: <347734@nixpkgs.nixlore.dev>
References: <347734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347734#issuecomment-2405466659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please separate the kernel updates on 2 different commits, otherwise we will not trigger OfBorg correctly.
