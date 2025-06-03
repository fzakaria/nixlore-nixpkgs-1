From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching npm deps from multiple lock files
Date: Tue, 03 Jun 2025 22:25:52 +0000
Message-ID: <413487.c2937453718@nixpkgs.nixlore.dev>
In-Reply-To: <413487@nixpkgs.nixlore.dev>
References: <413487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413487#issuecomment-2937453718
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using a second [`buildNpmPackage`](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage) with [`sourceRoot`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot) pointing to the docs directory.
