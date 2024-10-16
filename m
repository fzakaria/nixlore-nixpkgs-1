From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Wed, 16 Oct 2024 05:28:46 +0000
Message-ID: <303651.c2415765375@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2415765375
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A comment on another issue (https://github.com/NixOS/nixpkgs/issues/299754#issuecomment-2025419464) suggests this workaround:

> As a workaround, you can use `pkgsCross.arm-embedded.buildPackages.gdb` instead of `gcc-arm-embedded`
