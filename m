From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mealie` crashes on start-up, complaining about access to `/app/data`
Date: Mon, 22 Jul 2024 02:06:33 +0000
Message-ID: <329020.c2241909386@nixpkgs.nixlore.dev>
In-Reply-To: <329020@nixpkgs.nixlore.dev>
References: <329020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329020#issuecomment-2241909386
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try with the actual mealie module? (`services.mealie.enable = true;`)?

No, I ran it directly from the terminal using `nix-shell -p mealie --run mealie`. If it isn't intended to be run from a terminal, should I close this issue?
