From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlalchemy: 2.0.21 -> 2.0.22
Date: Wed, 25 Oct 2023 18:04:29 +0000
Message-ID: <262551.c1779791566@nixpkgs.nixlore.dev>
In-Reply-To: <262551@nixpkgs.nixlore.dev>
References: <262551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262551#issuecomment-1779791566
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlalchemy-utils (indirect dependency of nix-prefetch-scripts) is broken with 2.0.22: https://github.com/kvesteri/sqlalchemy-utils/issues/719
