From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 17:59:56 +0000
Message-ID: <348171.c2558538945@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558538945
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor nit: you can use dependencies without explicitly specifying individual outputs like `buildInputs = [ libdrm ];`. `.dev` is pulled in automatically when `buildInputs` is expanded with `getDev` at https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L307
