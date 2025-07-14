From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 01:08:30 +0000
Message-ID: <421163.c3067474172@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3067474172
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I had seen that, and that is probably a good idea, as much as it would bug me personally to have to have that eval warning every time I build my config for my laptop.

~~How would I go about simply adding a warning? I'm struggling a little searching through the stdenv documentation.~~ I figured something out. I could instead add a comment in `meta.knownVulnerabilities` with roughly the same text as the patch, but that causes a build failure and not just a warning.
