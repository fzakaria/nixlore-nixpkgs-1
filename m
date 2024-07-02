From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2024-06-01 -> 2024-07-02
Date: Tue, 02 Jul 2024 21:16:22 +0000
Message-ID: <323864.c2204446261@nixpkgs.nixlore.dev>
In-Reply-To: <323864@nixpkgs.nixlore.dev>
References: <323864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323864#issuecomment-2204446261
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I built `re2.tests` locally successfully on `x86_64-linux`.

It feels like `ofborg` has troubles building anything that touches close-to-stdenv `staging` in general (or when `staging` already has `stdenv` rebuild merged).

`chromium` was added to `tests` in https://github.com/NixOS/nixpkgs/commit/12c1a063bcf4bac7d6b0a629ace59500cb9d52a4 . Maybe @risicle has some thoughts on it's fate.
