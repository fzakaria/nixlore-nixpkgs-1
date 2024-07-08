From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cpython: pin to python 3.11
Date: Mon, 08 Jul 2024 10:38:28 +0000
Message-ID: <325499.r2162926552@nixpkgs.nixlore.dev>
In-Reply-To: <325499@nixpkgs.nixlore.dev>
References: <325499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325499#pullrequestreview-2162926552
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's a temporary override, it should go into configuration-common.nix traditionally. Otherwise LGTM.
