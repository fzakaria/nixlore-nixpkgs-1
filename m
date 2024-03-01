From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 20:54:20 +0000
Message-ID: <292496.c1973905047@nixpkgs.nixlore.dev>
In-Reply-To: <292496@nixpkgs.nixlore.dev>
References: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496#issuecomment-1973905047
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, found it. It's a `rust-mode` bug: https://github.com/rust-lang/rust-mode/issues/524
