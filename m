From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: 0.7.0 -> 0.8.0
Date: Tue, 08 Jul 2025 04:44:20 +0000
Message-ID: <423357.c3047337127@nixpkgs.nixlore.dev>
In-Reply-To: <423357@nixpkgs.nixlore.dev>
References: <423357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423357#issuecomment-3047337127
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the compilation error for owi:
```
 File "src/symbolic/solver.ml", line 36, characters 11-32:
ocaml5.1.1-owi> 36 |           (Smtml.Expr.Set.pretty
ocaml5.1.1-owi>                 ^^^^^^^^^^^^^^^^^^^^^
ocaml5.1.1-owi> Error: Unbound value Smtml.Expr.Set.pretty
```
