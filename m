From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin/make-bootstrap-tools.nix: use darwin.binutils-unwrapped
Date: Thu, 04 Jul 2024 14:48:48 +0000
Message-ID: <324579.r2159099821@nixpkgs.nixlore.dev>
In-Reply-To: <324579@nixpkgs.nixlore.dev>
References: <324579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324579#pullrequestreview-2159099821
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

confirmed `nix-build -A freshBootstrapTools.test` on x64 darwin

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
