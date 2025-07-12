From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: Add signature verification
Date: Sat, 12 Jul 2025 21:24:14 +0000
Message-ID: <415905.c3066055592@nixpkgs.nixlore.dev>
In-Reply-To: <415905@nixpkgs.nixlore.dev>
References: <415905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415905#issuecomment-3066055592
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I got it working with `preUnpack`.

**Question:** I'm getting the GPG keys from the bitcoin-core/guix-sigs repo, but I created a derivation for it in a separate file along side the bitcoin default.nix with the intention of also importing the derivation into the bitcoin knots package. That way, the derivation for the guix-sigs repo can be maintained in one place. Is this a sensible approach?
