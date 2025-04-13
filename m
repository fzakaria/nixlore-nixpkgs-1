From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduwuit: mark as EOL, nixos/conduwuit: remove
Date: Sun, 13 Apr 2025 15:37:51 +0000
Message-ID: <397902.c2800000962@nixpkgs.nixlore.dev>
In-Reply-To: <397902@nixpkgs.nixlore.dev>
References: <397902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397902#issuecomment-2800000962
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, **yes**, this was important to roll out as soon as possible to discourage new users from adopting conduwuit and to ensure the module does not ship with NixOS 25.05, for which we soon reach the no breaking changes phase: https://github.com/NixOS/nixpkgs/issues/393359
