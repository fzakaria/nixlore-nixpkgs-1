From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pgvecto.rs
Date: Mon, 15 Jan 2024 17:28:21 +0000
Message-ID: <274509.c1892557230@nixpkgs.nixlore.dev>
In-Reply-To: <274509@nixpkgs.nixlore.dev>
References: <274509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274509#issuecomment-1892557230
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

I've just managed to package `pgvecto.rs` version `0.1.14-beta` (and it took me way too long)! Unfortunately, I was getting a weird linker error on `0.1.13`, so I went straight for the beta instead.
I'll be keeping an eye for when it releases as a stable version (i.e., `0.1.14`).
I have to say that I have not tested it in Immich yet, but it builds and enables correctly on PostgreSQL.

With that said, I'll be submitting a draft PR shortly, so that I can start getting reviews.

Thank you @jcollie for telling me about `buildPgrxExtension`, that helped a lot. I got around the rust nightly limitation by using the `RUSTC_BOOTSTRAP` env variable and a few patches.
