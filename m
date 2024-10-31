From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Thu, 31 Oct 2024 18:57:51 +0000
Message-ID: <352679.c2450613372@nixpkgs.nixlore.dev>
In-Reply-To: <352679@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#issuecomment-2450613372
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could imagine a future nixpkgs (or a fork?) setting a default postgresql with jit enabled. If you then want to disable JIT... you don't want an error here.

If the default postgres becomes the one with jit, then we can provide a `postgres_no_jit` variant which the user can use to opt out `package = postgres_no_jit`.
