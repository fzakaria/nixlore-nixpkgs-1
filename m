From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] bluez: apply patch for CVE-2023-45866
Date: Mon, 11 Dec 2023 11:03:24 +0000
Message-ID: <272747.c1849839566@nixpkgs.nixlore.dev>
In-Reply-To: <272747@nixpkgs.nixlore.dev>
References: <272747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272747#issuecomment-1849839566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whole stdenv (including coreutils) seems OK now on Hydra, on current staging-23.05 branch: https://hydra.nixos.org/build/243659440
https://hydra.nixos.org/build/243659463
