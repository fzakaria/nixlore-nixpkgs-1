From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.memprof-limits: init at 0.2.1
Date: Mon, 10 Jun 2024 19:20:15 +0000
Message-ID: <318800.c2159121561@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800#issuecomment-2159121561
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you’re at it, please double-check what happens to `minimalOCamlVersion` and the like (i.e., arguments that are intended for dune wrapper and not for the underlying `mkDerivation`).
