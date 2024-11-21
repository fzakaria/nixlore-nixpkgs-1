From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixos-render-docs: init redirects system
Date: Thu, 21 Nov 2024 10:59:43 +0000
Message-ID: <356261.c2490799814@nixpkgs.nixlore.dev>
In-Reply-To: <356261@nixpkgs.nixlore.dev>
References: <356261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356261#issuecomment-2490799814
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering this change broke some downstream consumers (e.g.: [Home-Manager](https://github.com/nix-community/home-manager/issues/6110)), I strongly recommend us to **not** backport this so late in the release cycle.

Edit: even the CI is broken for this change, this is not a good sign.
