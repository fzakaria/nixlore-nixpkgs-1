From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Thu, 26 Sep 2024 14:44:35 +0000
Message-ID: <324127.c2377181068@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2377181068
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone had success testing this on aarch64?

It tries to build `python3Packages.insightface` which is broken on `aarch64-linux`, don't know if it would work removing it (without face recognition obviously).

Moreover `postgresqlPackages.pgvecto-rs` too is broken on `aarch64-linux` and there may be even other broken dependencies.
