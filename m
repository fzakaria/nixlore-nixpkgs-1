From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh: 2.58.0 -> 2.59.0
Date: Wed, 16 Oct 2024 22:58:17 +0000
Message-ID: <349060.c2418107015@nixpkgs.nixlore.dev>
In-Reply-To: <349060@nixpkgs.nixlore.dev>
References: <349060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349060#issuecomment-2418107015
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot knows how to update normal `stdenv.mkDerivation` packages and some language specific variants: buildGo, buildRust, some types of the node packaging. Update script is usually only needed if the package is complicated or if upstream publishes multiple versions and the bot needs to be told which version to use.
