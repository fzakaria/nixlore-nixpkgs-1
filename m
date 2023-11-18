From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Sat, 18 Nov 2023 13:06:35 +0000
Message-ID: <267259.c1817504838@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1817504838
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspected the same, and after reinstalling the gnome-keyring service (from home-manager), deleting and replacing the default keyring, reinstalling pinentry and all that stuff, now it works. 

One more thing to consider, though: it seems that the version tags for `proton-core` and `proton-vpn-logger` have been removed upstream. I had to replace the version with revision numbers in the respective derivations.
