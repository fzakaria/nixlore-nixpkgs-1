From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Wed, 22 May 2024 19:55:42 +0000
Message-ID: <310914.c2125639594@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2125639594
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eeedean @drupol Heads up: LM Studio devs updated the GNU/Linux filename package, adding `-Ubuntu-20.04`: https://github.com/NixOS/nixpkgs/pull/310914/commits/39adf42f96fdea869664ae532eb32f19d6a3e4a7

At first, I thought about adding a variable to handle the new string, but I don't feel it'll change for a while since 20.04 is an LTS release.

I thought about letting you know before proceeding with the change —you guys are the package maintainers- but I preferred agility over bureaucracy here, as this is a minimal change.

Let me know what you think and if you prefer moving the OS bit to its own variable.

Thanks!
