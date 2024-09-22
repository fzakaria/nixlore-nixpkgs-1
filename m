From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix 2.24 upgrade
Date: Sun, 22 Sep 2024 12:26:43 +0000
Message-ID: <343655.c2366764677@nixpkgs.nixlore.dev>
In-Reply-To: <343655@nixpkgs.nixlore.dev>
References: <343655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343655#issuecomment-2366764677
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the nix-update tests revealed a regression in switch-to-configuration-ng, which needs to be fixed nevertheless as it will break any nix update: https://github.com/NixOS/nixpkgs/pull/343709
