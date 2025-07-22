From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Tue, 22 Jul 2025 14:48:45 +0000
Message-ID: <424713.c3103143134@nixpkgs.nixlore.dev>
In-Reply-To: <424713@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#issuecomment-3103143134
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, `psycopg` is broken for aarch64 on master, and I have no desire to investigate the issue. Given that I do not use aarch64 and do not really want to maintain a working build for it, I have removed it from the supported platforms.

I also updated to the mentioned security release
