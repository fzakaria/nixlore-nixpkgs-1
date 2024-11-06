From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Wed, 06 Nov 2024 16:43:00 +0000
Message-ID: <351678.r2418890219@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#pullrequestreview-2418890219
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me! I am running this PR in my homelab with nginx, replacing acme and acme-dns

I really like the temporarilyOpenFirewall option!

Agnos really seems to work well with the systemd timer trigger. I had such a hack going for temporarily running acme-dns (which expects to run indefinitely)

Reviewed-by: evanrichter <evanrichter@users.noreply.github.com>
