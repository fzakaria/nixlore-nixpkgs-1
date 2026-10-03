From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Sat, 03 Oct 2026 06:08:14 +0000
Message-ID: <416320.c5966223624@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5966223624
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.11 is interesting. I think that **might** make a difference. I can only guess, but perhaps some "legacy" settings are getting in the way here.

Could you please try to 
- back up your technitium instance
- disable the service
- remove all config files so that your system looks like it has never seen technitium
- enable the service again and *only* add the proposed ReadWritePaths from suggestion number 4 above?
