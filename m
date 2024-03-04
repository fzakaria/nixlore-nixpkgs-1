From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Mon, 04 Mar 2024 22:04:26 +0000
Message-ID: <290662.c1977545754@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977545754
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StarGate01: However, I do agree with your line of reasoning. Even if libacr38u is at the latest version already, I noticed in https://github.com/NixOS/nixpkgs/commits/master/pkgs/tools/security/pcsclite/default.nix  
that there have been numerous changes to pcsclite in the past 5 months. No changes have been done to libacr38u since  Dec 27, 2022. So I think that the changes to pcsclite in the past months have broken the API/communications with libacr38u. It would be great if someone updated libacr38u to make it work again....
