From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Thu, 28 Mar 2024 14:22:56 +0000
Message-ID: <299606.c2025319399@nixpkgs.nixlore.dev>
In-Reply-To: <299606@nixpkgs.nixlore.dev>
References: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606#issuecomment-2025319399
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an extra ~60 MiB.  (Default binutils it's 84.8 MiB, and then the wrapper adds 18.1 MiB.)  The comment says "WARN: Enabling all targets increases output size to a multiple.", which makes me think the difference used to be bigger.
