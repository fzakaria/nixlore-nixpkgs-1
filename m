From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 29 May 2025 22:44:22 +0000
Message-ID: <361571.c2920745977@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2920745977
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @evilbulgarian If the option `config.services.dnsmasq.configFile`, that must mean you're somehow not using all the changes in this PR? I added `configFile` to the dnsmasq module in this commit [c876952](https://github.com/NixOS/nixpkgs/commit/c876952e0429e90ebefafd0a318c381ff48f68e5)

Roger thanks, will change how my flake pulls in the modules.
