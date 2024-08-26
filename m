From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Mon, 26 Aug 2024 06:28:45 +0000
Message-ID: <337345.c2309427630@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2309427630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just mean that there is going to be config churn (“breaking compatibility”) either way. Plain ALSA is niche enough, and its users likely to be skilled and sufficiently opinionated enough about their exact setup, that the alternatives and spellings listed in the previous migration guide seem adequate to me. I don’t think it really makes sense to advertise to users and I’m pretty sure we’ll get people who think they need to set `hardware.alsa.enable` and end up with subtly broken setups (though I grant that people will find a way to misuse almost any option and that that’s not a reason to block functionality by itself).
