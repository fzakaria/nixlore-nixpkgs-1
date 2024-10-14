From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.websockets: disable failing test
Date: Mon, 14 Oct 2024 15:07:19 +0000
Message-ID: <348544.c2411545572@nixpkgs.nixlore.dev>
In-Reply-To: <348544@nixpkgs.nixlore.dev>
References: <348544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348544#issuecomment-2411545572
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing in aiohttp, no energy left to resolve this.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348544`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- odoo
- odoo.dist
- odoo16
- odoo16.dist
- pytrainer
- pytrainer.dist
- stig
- stig.dist

  :white_check_mark: 2 packages built:

- circus
- circus.dist
