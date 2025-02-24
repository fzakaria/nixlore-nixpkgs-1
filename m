From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: 0.23.1 -> 0.23.2
Date: Mon, 24 Feb 2025 00:52:39 +0000
Message-ID: <384596.r2635857632@nixpkgs.nixlore.dev>
In-Reply-To: <384596@nixpkgs.nixlore.dev>
References: <384596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384596#pullrequestreview-2635857632
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm inclined to leave this broken on Darwin for a bit, actually. Freetube 0.23.1 doesn't work on *any* architecture, so the way I see it, this update makes it work on at least 50% of available architectures instead of 0%.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
