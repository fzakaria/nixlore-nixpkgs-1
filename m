From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.elaborate: fix passing `rust` (more)
Date: Sat, 02 Dec 2023 18:31:31 +0000
Message-ID: <271707.c1837223432@nixpkgs.nixlore.dev>
In-Reply-To: <271707@nixpkgs.nixlore.dev>
References: <271707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271707#issuecomment-1837223432
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo2nix and naersk haven't had any changes since `rust.config` made it into Nixpkgs master, and I don't see anything relevant in the [few commits crane has had in that time period](https://github.com/ipetkov/crane/commits/master).
