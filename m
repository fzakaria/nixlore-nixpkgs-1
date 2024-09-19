From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] system76-power & system76-scheduler: pkgs.linuxPackages -> pkgs
Date: Thu, 19 Sep 2024 08:21:59 +0000
Message-ID: <342921.c2360312798@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921#issuecomment-2360312798
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly confused by the `linuxPackages` attrset: is it for linux-specific packages or (more narrowly) linux-kernel-specific packages?  If it's the latter, then this change makes perfect sense.
