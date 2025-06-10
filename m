From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_nvim-treesitter_`master`_branch_=E2=86=92_`?= =?utf-8?q?main=3F`_branch?=
Date: Tue, 10 Jun 2025 07:23:55 +0000
Message-ID: <415438.c2957961815@nixpkgs.nixlore.dev>
In-Reply-To: <415438@nixpkgs.nixlore.dev>
References: <415438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415438#issuecomment-2957961815
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before blindly updating, the developer had this comment on my original issue:

https://github.com/nvim-treesitter/nvim-treesitter/issues/7944#issuecomment-2957926774

> No, don't do that! I do not want "distributions" blindly switching to the main branch, which is an incompatible rewrite and will be massively breaking to users.
> Instead, they should fix their mess where they do not install the parser versions that are specified here; queries are only guaranteed to be compatible with the exact commit tracked in the lockfile.
