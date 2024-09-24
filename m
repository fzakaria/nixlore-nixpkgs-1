From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall.service failure on upgrade
Date: Tue, 24 Sep 2024 06:48:43 +0000
Message-ID: <343533.c2370336975@nixpkgs.nixlore.dev>
In-Reply-To: <343533@nixpkgs.nixlore.dev>
References: <343533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343533#issuecomment-2370336975
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooting fixed the issue completely (regardless of `networking.firewall.checkReversePath`). Thank you for your help/sorry for the noise.
