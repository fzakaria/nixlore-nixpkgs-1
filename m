From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 13:48:31 +0000
Message-ID: <299606.c2025231478@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2025231478
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems we benignly assumed people would build strip with `--enable-targets=all`.

This is not the case in Nixpkgs, because it makes the binutils package huge.  So stripping by default sounds like it's going to break in the cross case without some better configuration mechanism, even if there is a strip in PATH?
