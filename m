From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: fix file-open dialog under plasma6 and add maintainer pbek
Date: Thu, 21 Mar 2024 12:18:32 +0000
Message-ID: <296096.c2012133096@nixpkgs.nixlore.dev>
In-Reply-To: <296096@nixpkgs.nixlore.dev>
References: <296096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296096#issuecomment-2012133096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because Plasma 5 installs kio by default: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/x11/desktop-managers/plasma5.nix#L217

Anyway, this is definitely the wrong approach.
