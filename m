From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: move package to by-name directory
Date: Tue, 31 Dec 2024 15:40:06 +0000
Message-ID: <369466.c2566544071@nixpkgs.nixlore.dev>
In-Reply-To: <369466@nixpkgs.nixlore.dev>
References: <369466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369466#issuecomment-2566544071
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > darwin.apple_sdk_11_0.stdenv should be same with stdenv now:
> > #352129
> 
> @wineee, so you think I can and should remove the lines in `pkgs/top-level/all-packages.nix` altogether?

Yes, this part of the code should not be needed
