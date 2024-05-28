From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6: black screen with a cursor after login
Date: Tue, 28 May 2024 12:53:59 +0000
Message-ID: <315246.c2135147215@nixpkgs.nixlore.dev>
In-Reply-To: <315246@nixpkgs.nixlore.dev>
References: <315246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315246#issuecomment-2135147215
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is here:

https://github.com/NixOS/nixpkgs/blob/93b5069466184dcf89db912e5e5a0e159cd18156/pkgs/top-level/all-packages.nix#L29355

It should use `kdePackages` instead of `libsForQt5`.
