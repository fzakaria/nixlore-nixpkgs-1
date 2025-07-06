From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Sun, 06 Jul 2025 19:12:53 +0000
Message-ID: <420978.c3042347276@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3042347276
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regardless of other changes, I'd put a bit of shell code in the derivation itself that checks at fetch time if `outputHash` and `SSL_CERT_FILE` form a dangerous combination:
> 
> I'm not sure I understand, yet. This is exactly what the proposed change ensures already, right? This seems like just a duplication of the same logic.

The reason for this is to reduce eval time or rather prevent increasing eval time.
