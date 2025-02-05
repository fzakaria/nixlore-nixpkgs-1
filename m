From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Wed, 05 Feb 2025 22:05:36 +0000
Message-ID: <376176.c2638140806@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2638140806
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for the work done already!

I'm testing this locally and as noted the nixos module works with sandboxing disabled. I also updated to the latest grist version (1.3.3) which includes your PR Scandiravian and tested without the patch and things seem to work. The diff is [here](https://gist.github.com/Erethon/fa022666177e28801e34058337696a0b).

I'll try looking at the sandboxing issue next.
