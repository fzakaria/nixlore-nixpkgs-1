From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Fri, 22 Nov 2024 09:33:54 +0000
Message-ID: <327052.r2453936127@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#pullrequestreview-2453936127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` is generated automatically and should not be edited manually as a result. In order to keep generation simple (and not necessitate constant updates to the code generator) we use version agnostic attributes unless the required version is know statically.

Temporary version changes can be implemented using `.override` in `pkgs/development/haskell-modules/configuration-common.nix`.
