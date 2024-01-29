From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Budgie Desktop 10.9
Date: Mon, 29 Jan 2024 10:56:11 +0000
Message-ID: <284633.c1914446031@nixpkgs.nixlore.dev>
In-Reply-To: <284633@nixpkgs.nixlore.dev>
References: <284633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284633#issuecomment-1914446031
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `gnome.gnome-bluetooth_1_0` is no longer needed with this update, see also [Arch packaging](https://gitlab.archlinux.org/archlinux/packaging/packages/budgie-desktop/-/commit/c5ab61315e6a5d1b1ebad0a45e9c1bcff0c19e69) and [this meson change](https://github.com/BuddiesOfBudgie/budgie-desktop/pull/459/files#diff-ca52c28bed545b49f19ddaab497e700ccf40e7bd85eb112b828b440a9b2f6b9f), 

From the Arch packaging changes it sounds like `gnome-menus` is also not needed [for a while](https://github.com/BuddiesOfBudgie/budgie-desktop/commit/6fd3e1a0c479fb6c3645ce6b939ff002d7753680#diff-4fc218545238c9a926e089d3c0c088b30fcad549d0317e31e8be5aa9dff1bb85).

@ofborg test budgie
