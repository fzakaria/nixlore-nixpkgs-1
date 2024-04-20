From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi5: init at 6.1.63-stable_20231123
Date: Sat, 20 Apr 2024 21:47:57 +0000
Message-ID: <284391.c2067789797@nixpkgs.nixlore.dev>
In-Reply-To: <284391@nixpkgs.nixlore.dev>
References: <284391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284391#issuecomment-2067789797
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything missing for this PR to be merged?

Policy clarification: this probably *should* go in nixos-hardware, but that's not built by Hydra.

> What is the relation to https://gitlab.com/vriska/nix-rpi5/-/blob/main/linux-rpi.nix?ref_type=heads from your wiki page https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5 ? It looks equivalent, so could we remove that external dependency?

This PR is an attempt to upstream that, yes.
