From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.libbs: init at 2.8.0
Date: Tue, 11 Mar 2025 17:05:04 +0000
Message-ID: <369305.c2715097398@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305#issuecomment-2715097398
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is network access to localhost not okay? It launches a server and then uses a client to test it Since this is a network service I think that's the only way to test it

on Darwin it has to be enabled manually with `__darwinEnableLocalNetworking` or something like that
