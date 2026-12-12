From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Sat, 12 Dec 2026 15:09:24 +0000
Message-ID: <562003.c7653957238@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-7653957238
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system76-power's forced PCI rescan broke Wi-Fi on my system after switching. I think we probably want to differentiate between packages Pop!_OS uses because they target System76 hardware primarily, and packages that COSMIC actually recommends. system76-power appears to be the former — cosmic-session's debian/control doesn't recommend it, for example. Even if it does have exclusive features, I'm not sure a power daemon focused on one manufacturer's hardware makes sense as a default on NixOS.
