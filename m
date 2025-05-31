From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 05:14:16 +0000
Message-ID: <398998.c2924317469@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2924317469
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could think of a solution when the nix foundation would have an apple developer account and you change the app id for the nix package it would theoretically be possible that the nix foundation signs it, but this would not work for self builders...

Every input to a derivation has to be known by a hash. While the hash of a private key could be made public this would go against Nix's aim of reproducible builds.
