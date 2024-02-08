From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: enhance reproducibility of VFAT ESP
Date: Thu, 08 Feb 2024 14:23:15 +0000
Message-ID: <287237.c1934228455@nixpkgs.nixlore.dev>
In-Reply-To: <287237@nixpkgs.nixlore.dev>
References: <287237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287237#issuecomment-1934228455
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds like something we should/can fix upstream in systemd.

I thought about this as well, but this is probably implemented in a sane way in systemd, as it will literally just copy a local tree. The user should be responsible for preparing the local tree so that the files are correct, if he depends on that.
