From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Sun, 25 May 2025 16:50:42 +0000
Message-ID: <407742.c2907939917@nixpkgs.nixlore.dev>
In-Reply-To: <407742@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#issuecomment-2907939917
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config is here: https://gitlab.com/K900/nix/-/blob/master/machines/miyuki/meet.nix?ref_type=heads

For not redirecting to OIDC, you want `FRONTEND_IS_SILENT_LOGING_ENABLED = "0";` (sic!, typo should be fixed in the next release). No issues with Livekit that I can see.
