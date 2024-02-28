From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Wed, 28 Feb 2024 18:57:59 +0000
Message-ID: <291892.r1907048886@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#pullrequestreview-1907048886
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apologies @Sanskarzz, I made a mistake 😔 The suggestion to use `finalAttrs` applies to `stdenv.mkDerivation` but not to `buildGoModule` please revert those changes and squash the commits so that there is one commit for the added maintainer and one commit for the new package.
