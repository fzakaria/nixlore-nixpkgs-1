From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Thu, 08 Aug 2024 20:06:47 +0000
Message-ID: <319628.c2276566149@nixpkgs.nixlore.dev>
In-Reply-To: <319628@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#issuecomment-2276566149
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for rebase, @heywoodlh, mind formatting the package using:
`nix run nixpkgs#nixfmt-rfc-style -- pkgs/by-name/cr/create-dmg/package.nix`, please? This should address the failed nixfmt check..
