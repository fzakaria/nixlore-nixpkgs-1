From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Thu, 08 Aug 2024 09:48:48 +0000
Message-ID: <332957.c2275409994@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2275409994
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With 1.80, client builds, but server doesn't without `cargo update` (as you predicted, @alyssais) but then after the `cargo update` client fails with many errors.

This sounds like you just need to be a bit more precise with what you're updating — you don't need to update every single dependency, just the one problematic one.
