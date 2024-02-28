From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 16.0.6 -> 17.0.6 on Linux
Date: Wed, 28 Feb 2024 07:49:00 +0000
Message-ID: <285333.c1968411001@nixpkgs.nixlore.dev>
In-Reply-To: <285333@nixpkgs.nixlore.dev>
References: <285333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285333#issuecomment-1968411001
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like (almost) all regression would be solved after that PR, so why waste the separate builds instead of merging to `staging`?  (and perhaps picking a few bits during `staging-next`)
