From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Wed, 12 Jun 2024 07:32:26 +0000
Message-ID: <319153.c2162309867@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2162309867
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Without this change evaluation may fail when cross compiling to a system
>       that does not have:
>       `stdenv.hostPlatform.extensions.staticLibrary`

What systems are these?  It looks to me from lib/systems/default.nix that every system should have that set.
