From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/ghcup: init at v0.1.50.1
Date: Mon, 02 Feb 2026 11:50:16 +0000
Message-ID: <385862.c3834662373@nixpkgs.nixlore.dev>
In-Reply-To: <385862@nixpkgs.nixlore.dev>
References: <385862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385862#issuecomment-3834662373
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not deadset about this. We _can_ fix ghcup. People could install it in a nix shell on a non-nixos system. That would not be completely useless, bu we decided to go a different route in 

- #481229

if we fix the ghcup build we should somehow push for ghcup printing a helpful warning on nixos.
