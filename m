From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] satyrographosInstallHook: init
Date: Sun, 12 Jan 2025 05:07:53 +0000
Message-ID: <372555.c2585589886@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555#issuecomment-2585589886
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's give it a try.
We now prefer to create hooks rather than new builders, so we could prepare something like `satysfiInstallHook` and use it with `stdenv.mkDerivation`.
