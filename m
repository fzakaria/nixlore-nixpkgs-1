From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove deprecations up until 24.11 (staging part)
Date: Sun, 17 Nov 2024 16:18:53 +0000
Message-ID: <356735.c2481340819@nixpkgs.nixlore.dev>
In-Reply-To: <356735@nixpkgs.nixlore.dev>
References: <356735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356735#issuecomment-2481340819
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop the Go commit, args have already been removed for `buildGoModule` on staging, and `buldGoPackage` is removen in total on https://github.com/NixOS/nixpkgs/pull/349478, so this will only cause merge conflict between staging and master.
