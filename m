From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Sat, 26 Jul 2025 09:59:06 +0000
Message-ID: <273815.c3121579922@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3121579922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having let this simmer for a while, I feel like #296769 might be a step too far for now, but could be used as a more correct implementation *under* the *current* `mkDerivation` interface. In other words, it brings the `callPackage` overrides and `mkDerivation` arguments into a single fixpoint as it should, but leaves the `mkDerivation` user interface largely unchanged.
