From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-12-05
Date: Fri, 06 Dec 2024 08:07:30 +0000
Message-ID: <362160.c2522459129@nixpkgs.nixlore.dev>
In-Reply-To: <362160@nixpkgs.nixlore.dev>
References: <362160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362160#issuecomment-2522459129
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with this change.
The machine that I tested it on, hangs at loading the kernel EFI stub and never gets passed it.
