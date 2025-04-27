From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build for musl
Date: Sun, 27 Apr 2025 01:31:00 +0000
Message-ID: <402027.r2796797559@nixpkgs.nixlore.dev>
In-Reply-To: <402027@nixpkgs.nixlore.dev>
References: <402027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402027#pullrequestreview-2796797559
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

{pkgsMusl,pkgs}.libselinux work on x86_64. Tried running a few of the programs, they seem good.

Edit: Thanks for trying to get this fixed upstream too!

Reviewed-by: numinit <numinit@users.noreply.github.com>
