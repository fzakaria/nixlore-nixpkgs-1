From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvecto-rs: 0.2.1 -> 0.3.0
Date: Mon, 29 Jul 2024 12:13:52 +0000
Message-ID: <321617.c2255769428@nixpkgs.nixlore.dev>
In-Reply-To: <321617@nixpkgs.nixlore.dev>
References: <321617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321617#issuecomment-2255769428
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.79 seems to already be in master, but perhaps we should only merge this after Immich supports 0.3.0?
See https://github.com/immich-app/immich/discussions/11091

Especially relevant since https://github.com/NixOS/nixpkgs/pull/324127 requires this package.

EDIT: Keeping it as draft for now due to this.
