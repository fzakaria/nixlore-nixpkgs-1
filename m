From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 19:41:17 +0000
Message-ID: <299606.c2025978009@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2025978009
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what do you think about the binutils all targets size?  I _think_ from looking at the commit logs it was you that set it up not to build all of them.  Is the current size saving worth it?
