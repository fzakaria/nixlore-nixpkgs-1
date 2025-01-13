From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.camlp4: fix build
Date: Mon, 13 Jan 2025 10:05:34 +0000
Message-ID: <372762.r2546189725@nixpkgs.nixlore.dev>
In-Reply-To: <372762@nixpkgs.nixlore.dev>
References: <372762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372762#pullrequestreview-2546189725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The extra indent for the last argument to `lib.throwIf` is unnecessary. It might be worth reporting this bug (of `nixfmt`) upstream.

Reviewed-by: vbgl <vbgl@users.noreply.github.com>
