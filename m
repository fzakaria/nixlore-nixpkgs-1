From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manual-html: `expected a set but found null: null`
Date: Wed, 11 Jun 2025 15:32:12 +0000
Message-ID: <415767.c2963294224@nixpkgs.nixlore.dev>
In-Reply-To: <415767@nixpkgs.nixlore.dev>
References: <415767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415767#issuecomment-2963294224
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be due to #415666 
See https://github.com/NixOS/nixpkgs/pull/415666#issuecomment-2961683736 and should be fixed by https://github.com/NixOS/nixpkgs/pull/415719
