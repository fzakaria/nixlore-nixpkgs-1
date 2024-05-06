From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 09:36:14 +0000
Message-ID: <308815.r2040365462@nixpkgs.nixlore.dev>
In-Reply-To: <308815@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#pullrequestreview-2040365462
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Other changes are okay, though note that we don't really need to order the input args, nor do we use `nixpkgs-fmt` in nixpkgs (the official formatter is `nixfmt-rfc-style`). If reformatting, that should be a separate commit ideally.
