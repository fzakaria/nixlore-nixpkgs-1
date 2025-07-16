From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 20:26:34 +0000
Message-ID: <420888.c3080366830@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080366830
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With m1n1 in Nixpkgs, I could use my own kernel override and easily use NixOS on Apple Silicon without needing any extra third-party Nix code.

We also need Asahi's fork of u-boot to get a boot environment, plus the NixOS config to glue it all together with the kernel device trees. If one assumes the device trees do not change much, you could just override the kernel today.
