From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-rfc-style: 2024-03-01 -> 2024-05-28
Date: Fri, 07 Jun 2024 02:24:57 +0000
Message-ID: <317552.c2153737736@nixpkgs.nixlore.dev>
In-Reply-To: <317552@nixpkgs.nixlore.dev>
References: <317552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317552#issuecomment-2153737736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually this could've been bad if anything changed regarding the formatting, because of the [GitHub action](https://github.com/NixOS/nixpkgs/blob/1826895dfc9976b61b20631b7f61cfc6430def40/.github/workflows/check-nix-format.yml). Since it uses `pull_request_target`, we would've only found out after merging. This needs some work for https://github.com/NixOS/nixpkgs/issues/322520
