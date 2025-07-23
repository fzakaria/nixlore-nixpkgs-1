From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove with lib usage
Date: Wed, 23 Jul 2025 12:30:23 +0000
Message-ID: <413393.c3107823105@nixpkgs.nixlore.dev>
In-Reply-To: <413393@nixpkgs.nixlore.dev>
References: <413393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413393#issuecomment-3107823105
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine by me, although I would prefer if `inherit (lib) mkIf mkMerge;` was removed as well, even though it will cause many formatting changes.
