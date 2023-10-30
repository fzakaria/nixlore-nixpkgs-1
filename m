From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Mon, 30 Oct 2023 05:34:30 +0000
Message-ID: <264250.r1703293837@nixpkgs.nixlore.dev>
In-Reply-To: <264250@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#pullrequestreview-1703293837
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should an entry be added in `pkgs/top-level/aliases.nix`?

@natsukium The eval is failing because https://github.com/NixOS/nixpkgs/pull/264290 isn't included, needs rebase
