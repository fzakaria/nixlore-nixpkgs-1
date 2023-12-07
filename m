From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] bluez: apply patch for CVE-2023-45866
Date: Thu, 07 Dec 2023 20:21:20 +0000
Message-ID: <272747.c1846052476@nixpkgs.nixlore.dev>
In-Reply-To: <272747@nixpkgs.nixlore.dev>
References: <272747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272747#issuecomment-1846052476
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coreutils` fails to build for me on `x86_64-linux` on `staging-23.05`. but `bluez` builds for me when applying the patch on `nixos-23.05`
