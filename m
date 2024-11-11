From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 17:58:03 +0000
Message-ID: <355053.c2468741735@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#issuecomment-2468741735
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note also the CI failure.
> 
> This is caused by not adding the `yarn-berry3` and `yarn-berry4` to pkgs/by-name which doesn't make sense here

Hmm seems like a false negative to me. Let's ask the advice of @NixOS/nixpkgs-vet .
