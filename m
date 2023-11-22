From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Wed, 22 Nov 2023 09:53:54 +0000
Message-ID: <268995.c1822441339@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#issuecomment-1822441339
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not a big fan of this change.

https://systemd.io/BUILDING_IMAGES/ also recommends people not setting machine-id when building images.

Also there are multiple ways for people to set this.  (kernel command line vs  environment.etc). I think people should just use environment.etc or the kernel command line if they want to mess with this.
