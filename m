From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 4.17.1 -> 5.0.5
Date: Sun, 16 Mar 2025 23:50:17 +0000
Message-ID: <390451.c2727723753@nixpkgs.nixlore.dev>
In-Reply-To: <390451@nixpkgs.nixlore.dev>
References: <390451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390451#issuecomment-2727723753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor once again, I am asking for more time for maintainers to review the changes before merging, especially in major version bumps like this.

Skimmed through [upstream diff](https://github.com/vrana/adminer/compare/v4.17.1...v5.0.5), looks okay.

Release announcements:

- https://php.vrana.cz/adminer-5-0-0.php
- https://php.vrana.cz/adminer-5-0-3.php
- https://php.vrana.cz/adminer-5-0-5.php

Notable changes:

- Switched to using namespaces. Out-of-tree plug-ins will need to be updated.
- `enum-types` plug-in functionality is now built-in, the plug-in was [removed](https://github.com/vrana/adminer/commit/edd7c67797fe27899a1745689015c51057bda4db)
- Dark mode enabled if `adminer.css` is missing, `adminer-dark.css` now supported https://php.vrana.cz/tmavy-vzhled-v-css.php
