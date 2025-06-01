From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: re-init at 7.4.3684.43
Date: Sun, 01 Jun 2025 19:38:47 +0000
Message-ID: <412571.c2927756888@nixpkgs.nixlore.dev>
In-Reply-To: <412571@nixpkgs.nixlore.dev>
References: <412571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412571#issuecomment-2927756888
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @wineee @marcusramberg Could you please also handle the backport to 24.11 since it still has security support for about 1 month?
> 
> Based on what's shown at https://search.nixos.org/packages, it appears NixOS 24.11 has been deprecated

It is deprecated in favor of 25.05 but still has security support. Each NixOS release gets 7 months of security support so we can some overlap between releases.
