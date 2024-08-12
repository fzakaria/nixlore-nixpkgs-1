From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cassandra cqlsh is not working
Date: Mon, 12 Aug 2024 18:40:28 +0000
Message-ID: <329864.c2284678042@nixpkgs.nixlore.dev>
In-Reply-To: <329864@nixpkgs.nixlore.dev>
References: <329864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329864#issuecomment-2284678042
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest you use `wrapPythonPrograms` for `cqlsh` instead of plain `wrapProgram`, and supply the `cassandra-driver` in its pythonpath - grep nixpkgs to see usage examples.

Though I suggest taking note of the dependency footprint the `cassandra-driver` package will add to this.
