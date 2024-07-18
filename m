From: "lytedev" <lytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve NixOS error messages for systemd.services config
Date: Thu, 18 Jul 2024 15:56:26 +0000
Message-ID: <275296.c2236921949@nixpkgs.nixlore.dev>
In-Reply-To: <275296@nixpkgs.nixlore.dev>
References: <275296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275296#issuecomment-2236921949
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with above -- that would be very cool. For myself, I was able to troubleshoot by examining the relevant systemd man pages. In my case, I am configuring `systemd-networkd`, so `man systemd.network` had the fields and values well-documented. In this case, you could look at  `man systemd.service`.
