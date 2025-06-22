From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 22 Jun 2025 17:14:30 +0000
Message-ID: <415184.c2994330024@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-2994330024
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-shell -E "with import $PWD {}; mkShell {buildInputs = [(python3.withPackages (p: [p.snappy]))];}" --command "python -c 'import snappy; print(snappy.Manifold(\"m015\").chern_simons(accuracy=True))'"
> (-0.153204133, 9)
> ```

That is the expected result, same as x86_64, so I have no idea why the test failed.
