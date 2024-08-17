From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-alertmanager: init at 0.3.0
Date: Sat, 17 Aug 2024 22:11:46 +0000
Message-ID: <335409.c2294999872@nixpkgs.nixlore.dev>
In-Reply-To: <335409@nixpkgs.nixlore.dev>
References: <335409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335409#issuecomment-2294999872
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I did `nix-shell -p nixfmt --run "nixfmt alertmanager.nix"` and force pushed the change, so I don't know why nixfmt-check is still failing.

You maybe have a nixpkgs with the old nixfmt that isn't formatting according to the RFC. Try with `nix-shell -p nixfmt-rfc-style --run "nixfmt alertmanager.nix"`.
