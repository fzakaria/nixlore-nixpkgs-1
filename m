From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh: 2.58.0 -> 2.59.0
Date: Thu, 17 Oct 2024 01:23:26 +0000
Message-ID: <349060.c2418301088@nixpkgs.nixlore.dev>
In-Reply-To: <349060@nixpkgs.nixlore.dev>
References: <349060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349060#issuecomment-2418301088
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bot knows how to update normal `stdenv.mkDerivation` packages and some language specific variants: buildGo, buildRust, some types of the node packaging. Update script is usually only needed if the package is complicated or if upstream publishes multiple versions and the bot needs to be told which version to use.

Without a `passthru.updateScript` attribute, how does the bot know to update? I thought it only attempts updates on a derivation that has that attribute defined
