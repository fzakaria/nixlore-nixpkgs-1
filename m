From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-sql: fix source hash
Date: Tue, 13 Aug 2024 04:18:22 +0000
Message-ID: <332824.c2285309650@nixpkgs.nixlore.dev>
In-Reply-To: <332824@nixpkgs.nixlore.dev>
References: <332824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332824#issuecomment-2285309650
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the current error I'm getting on mac, it looks to me as if this hash is indeed different on macOS:
```
error: hash mismatch in fixed-output derivation '/nix/store/yaaf6yx9d3z5ym19j2pf9zkrizhirvqr-source.drv':
         specified: sha256-idQB8Wqw7lvU192y7+UgFvcwlmY71/mu9jJ4hRc4ud4=
            got:    sha256-ZURUEd7TokBIVVejRoBiXMQ1XwUEgMnzOhQiV+Tdpk0=
error: 1 dependencies of derivation '/nix/store/gkj82kn7lv4npd2y312dxf47q6l07mb7-sql-grammar-0.0.0+rev=b817500.drv' failed to build
```
