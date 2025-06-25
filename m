From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Wed, 25 Jun 2025 07:10:41 +0000
Message-ID: <419729.r2956929090@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#pullrequestreview-2956929090
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The changes described are not improvements

- overriding installPhase of buildRustDerivation is not a bad thing
- r-ryantm can update it just fine with its default update script
- `with lib;` in the meta section is not a bad thing
