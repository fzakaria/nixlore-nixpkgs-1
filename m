From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.camlp4: fix build
Date: Sun, 12 Jan 2025 14:56:39 +0000
Message-ID: <372762.c2585766377@nixpkgs.nixlore.dev>
In-Reply-To: <372762@nixpkgs.nixlore.dev>
References: <372762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372762#issuecomment-2585766377
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please explicitly disable `ulex` and `config-file`? They won’t build with OCaml ≥ 5.0 but were hidden behind the disabled `camlp4`.
