From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages: fix pip build on python that does not ship with tomllib
Date: Sun, 05 May 2024 14:50:15 +0000
Message-ID: <309124.c2094838829@nixpkgs.nixlore.dev>
In-Reply-To: <309124@nixpkgs.nixlore.dev>
References: <309124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309124#issuecomment-2094838829
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309124` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- odoo
- odoo.dist
- odoo15
- odoo15.dist
- stig
- stig.dist

  2 packages failed to build:

- pytrainer
- pytrainer.dist
