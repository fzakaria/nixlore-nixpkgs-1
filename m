From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Mon, 15 Jul 2024 07:22:16 +0000
Message-ID: <325527.c2227848280@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2227848280
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 325527"` command appears to have worked fine on my aarch64-linux box (M2 Macbook Pro).
> 
> Which is kind of odd and unexpected.

That is indeeed surprising 😄

---

Nevertheless I'd like to move forward this version update as I don't see the need to block it bc of an already unstable build process on darwin. @Trundle @veehaitch Did you get a chance to review this yet?

---

We should however open another issue for the broken check step on Darwin. Or we should disable the check step (specifically for Darwin) altogether as was suggested further above.
