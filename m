From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: enhance reproducibility of VFAT ESP
Date: Fri, 05 Apr 2024 13:11:09 +0000
Message-ID: <287237.c2039770255@nixpkgs.nixlore.dev>
In-Reply-To: <287237@nixpkgs.nixlore.dev>
References: <287237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287237#issuecomment-2039770255
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe this is really a permanently desirable solution that's why I'm hesitant to merge it.

Definitely agree. Together with @malt3 and @katexochen, we took the time to identify the issue in systemd-repart.

Opened an upstream issue: https://github.com/systemd/systemd/issues/32117
