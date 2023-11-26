From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Sun, 26 Nov 2023 11:47:16 +0000
Message-ID: <265521.c1826761637@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1826761637
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that [patch is queued for 6.6.3](https://lore.kernel.org/stable/20231124172040.970792168@linuxfoundation.org/) (I didn't confirm the patch works, for now I worked around it with `create  dns_resolver *  * /run/current-system/sw/bin/key.dns_resolver %k` in `/etc/request-key.conf`).
