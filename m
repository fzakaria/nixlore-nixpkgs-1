From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Wed, 09 Apr 2025 14:54:17 +0000
Message-ID: <397233.c2790015743@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2790015743
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nixpkgs-review' --command 'nixpkgs-review pr 397233'` and got an OOM on my 16G aarm64 SBC, I don't have a copy of the repo on my laptop and I'm on mobile internet, but I'll get one when I get home and try on my laptop.

So far the build seem to be doing fine, maybe I'll need to lower the parallelism on it to get through on the SBC.
