From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-contract: 2.3.2 -> 2.4.0
Date: Mon, 02 Jun 2025 13:33:24 +0000
Message-ID: <406278.c2930751919@nixpkgs.nixlore.dev>
In-Reply-To: <406278@nixpkgs.nixlore.dev>
References: <406278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406278#issuecomment-2930751919
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm.. a couple of thoughts:
- We have `netbox_4_1` and `netbox_4_2` right now. With the current setup, plugins won't work with both of them, right?
- Any plan to package `netbox_4_3`, yet?
- How can we find a way that avoids creating a mass of plugin update PRs, which we all need to be aware of that they don't work - especially when all tests are green?
