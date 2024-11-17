From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove deprecations up until 24.11 (staging part)
Date: Sun, 17 Nov 2024 16:24:04 +0000
Message-ID: <356735.c2481351815@nixpkgs.nixlore.dev>
In-Reply-To: <356735@nixpkgs.nixlore.dev>
References: <356735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356735#issuecomment-2481351815
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please drop the Go commit, args have already been removed for `buildGoModule` on staging, and `buldGoPackage` is removen in total on #349478, so this will only cause merge conflict between staging and master.

Thanks for the heads-up. In fact, half of my commit was already gone by rebasing on staging (modules part) - didn't even notice. Dropped!
