From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 06 Apr 2025 22:38:37 +0000
Message-ID: <361571.c2781706596@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2781706596
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the initial comments!

I've made some progress on the updates.
Not many major changes to the Nix packages and modules, just patches and dependencies have changed a bit for the main pihole and pihole-ftl packages.

The web frontend seems to have changed from a regular PHP app to use `.lp` files, which at the least is a different framework than usual. I'll have to dig a bit more into those tomorrow.
