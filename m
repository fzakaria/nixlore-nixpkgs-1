From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome desktop takes a long time to open after GDM login
Date: Fri, 08 Dec 2023 14:29:33 +0000
Message-ID: <272909.c1847279238@nixpkgs.nixlore.dev>
In-Reply-To: <272909@nixpkgs.nixlore.dev>
References: <272909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272909#issuecomment-1847279238
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. This sucks.

I'll fix it.
- Apply patch to libnvme and backport to 23.11.
- Backport libblockdev 3.0.4 to 23.11 

I'll keep you updated.
