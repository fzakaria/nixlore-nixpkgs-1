From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 28 Jan 2025 11:10:20 +0000
Message-ID: <374070.c2618692330@nixpkgs.nixlore.dev>
In-Reply-To: <374070@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#issuecomment-2618692330
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory, that should be possible, but I am not a fan of being unable to pin the UID and GID to ensure consistency across multiple system when needed and therefore tend to use specific user and group options.

IMO this is a downstream consumer thing you could handle in your own configuration, though I don't have very strong feelings about it.
