From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 03:24:49 +0000
Message-ID: <289701.c1953426202@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1953426202
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ckiee, I've tried my best to emulate other packages (specifically [`cargo-pgx`](https://github.com/NixOS/nixpkgs/commit/815fed2e05a17838b7c3f6be448428fa5fccd1e4)) when it comes to adding multiple version support for `logiops`. As for basic testing, I've been able to use any of `{ logiops, logiops_0_2_3, logiops_0_3_3 }` in my personal configuration as the binary for the `systemd` service, and all seem to be working fine. I looked through your old PR and integrated some of the changes as well; please let me know if there is anything else I could do better.
