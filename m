From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam.fontPackages
Date: Tue, 03 Dec 2024 15:58:37 +0000
Message-ID: <361328.c2514958791@nixpkgs.nixlore.dev>
In-Reply-To: <361328@nixpkgs.nixlore.dev>
References: <361328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361328#issuecomment-2514958791
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nerd-fonts has been refactored. Please search for nerd-fonts on search.nixos.org to get the corresponding font package.

steam.fontPackages does not reference nerd fonts by default, so this is not an issue. Also, expect breaking changes on unstable channel.
