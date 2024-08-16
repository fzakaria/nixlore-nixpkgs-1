From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen-guest-agent: 0.3.0 -> 0.4.0-unstable-2024-05-31
Date: Fri, 16 Aug 2024 17:01:08 +0000
Message-ID: <332306.c2293850832@nixpkgs.nixlore.dev>
In-Reply-To: <332306@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306#issuecomment-2293850832
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested on both a XCP-ng and a NixOS host. In both instances, the guest created the XenStore entries.

---

Result of `nixpkgs-review pr 332306` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xen-guest-agent
