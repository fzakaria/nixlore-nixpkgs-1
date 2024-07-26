From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: bootstrap from source
Date: Fri, 26 Jul 2024 07:39:39 +0000
Message-ID: <324982.c2252157541@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982#issuecomment-2252157541
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks. I'll try building from 0.17; the wiki page for [building LDC](https://wiki.dlang.org/Building_LDC_from_source) says that 0.17 can be used for bootstrapping, and by the looks `dmd-rewrite-last-cdmd` uses the same frontend as 0.17 anyway.
