From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvecto-rs: 0.2.1 -> 0.3.0
Date: Tue, 30 Jul 2024 00:17:05 +0000
Message-ID: <321617.c2257231034@nixpkgs.nixlore.dev>
In-Reply-To: <321617@nixpkgs.nixlore.dev>
References: <321617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321617#issuecomment-2257231034
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this on master and it builds now. I had to do a small change to `buildPgrxExtension` since upstream removed the `pg_test` feature from their crate.
