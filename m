From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix incorrect hash for riscv/ppc patch
Date: Wed, 13 Mar 2024 08:36:19 +0000
Message-ID: <295535.c1993822170@nixpkgs.nixlore.dev>
In-Reply-To: <295535@nixpkgs.nixlore.dev>
References: <295535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295535#issuecomment-1993822170
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetchPatch function does some normalisation like removing comments and other unstable parts
