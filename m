From: "dev-sfuentes" <dev-sfuentes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify not working
Date: Sun, 23 Jun 2024 02:09:32 +0000
Message-ID: <263197.c2184343155@nixpkgs.nixlore.dev>
In-Reply-To: <263197@nixpkgs.nixlore.dev>
References: <263197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263197#issuecomment-2184343155
X-GitHub-Login: dev-sfuentes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add, in case someone stumbles upon your same issue but is not because of XWayland (at least it wasn't for me), but in reality a cache issue, as the [Wiki of Spotify in NixOS](https://nixos.wiki/wiki/Spotify) says; if you "libcurl-gnutls.so.4: no version information available" like you had, then you need to remove or clean the $HOME/.cache/spotify folder.
It happened to me when I tried while upgrading from NixOS 23.11 to 24.05 in my flake.
