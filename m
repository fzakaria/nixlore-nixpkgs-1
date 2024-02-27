From: "siddhantk232" <siddhantk232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Tue, 27 Feb 2024 11:43:42 +0000
Message-ID: <282798.c1966366789@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-1966366789
X-GitHub-Login: siddhantk232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I am able to use this branch to [build a rust binary](https://github.com/fastn-stack/fastn/pull/1745/) which I couldn't build with `nixpkgs-unstable`.
