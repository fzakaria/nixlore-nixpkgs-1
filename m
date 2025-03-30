From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: 1.2.4 -> 1.3.0
Date: Sun, 30 Mar 2025 13:23:39 +0000
Message-ID: <384043.r2727902565@nixpkgs.nixlore.dev>
In-Reply-To: <384043@nixpkgs.nixlore.dev>
References: <384043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384043#pullrequestreview-2727902565
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are here, let's cleanup the package.
Could you also get rid of `with lib;` in `meta`?

Otherwise LGTM.
