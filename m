From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Tue, 19 Mar 2024 17:51:41 +0000
Message-ID: <296866.c2007798766@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2007798766
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah how do I make sure that `gnome.nix` isn't loaded twice?

Edit: Even disabling that didn't fix it, now i'm getting the same kind of error but for `/nixos/modules/services/x11/desktop-managers/plasma5.nix` and even `/nixos/modules/services/x11/desktop-managers/default.nix`
