From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.ppxlib: 0.30.0 -> 0.32.0
Date: Fri, 05 Apr 2024 11:59:55 +0000
Message-ID: <301752.c2039619945@nixpkgs.nixlore.dev>
In-Reply-To: <301752@nixpkgs.nixlore.dev>
References: <301752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301752#issuecomment-2039619945
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `vcaml` and `ppx_cstubs` with OCaml 5.1. An easy “fix” might be to mark them as broken.
