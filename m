From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make inputDerivation never fixed-output
Date: Mon, 15 Apr 2024 07:54:50 +0000
Message-ID: <304213.c2056002118@nixpkgs.nixlore.dev>
In-Reply-To: <304213@nixpkgs.nixlore.dev>
References: <304213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304213#issuecomment-2056002118
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(fwiw, this code is almost not used at all, except in obscure corners of the test suite, on input-addressed derivations)
