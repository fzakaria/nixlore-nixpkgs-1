From: "tmssngr" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Sat, 15 Mar 2025 18:15:46 +0000
Message-ID: <390039.c2726907448@nixpkgs.nixlore.dev>
In-Reply-To: <390039@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#issuecomment-2726907448
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the instruction `nix-shell -p nixfmt` was misleading. It should have been `nix-shell -p nixfmt-rfc-style`.

@jraygauthier, could you please help me with the failing tests? I've used the *smartgit* as a base and reckon, it would fail today, too.
