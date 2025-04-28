From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh-clean: takes 1m on boot
Date: Mon, 28 Apr 2025 11:07:02 +0000
Message-ID: <402401.c2834886545@nixpkgs.nixlore.dev>
In-Reply-To: <402401@nixpkgs.nixlore.dev>
References: <402401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402401#issuecomment-2834886545
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because the service is persistent, if the system was off during the time the service would have run, it will instead run on boot. By default it's weekly, so if the system was off 1 week after the timer previously triggered, it will instead trigger on boot:

This explains everything for me, thanks.
