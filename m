From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: Fix support for `SCRIPT_NAME` setting
Date: Wed, 19 Jun 2024 10:59:02 +0000
Message-ID: <262892.r2127879291@nixpkgs.nixlore.dev>
In-Reply-To: <262892@nixpkgs.nixlore.dev>
References: <262892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262892#pullrequestreview-2127879291
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, if the test passes I'm okay with this.

Could you please split the commit to have the following history:

1. `nixos/tandoor-recipes: fix working directory`
2. `nixosTests.tandoor-recipes-script-name: init`
