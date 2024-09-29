From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup package that just packages rustup
Date: Sun, 29 Sep 2024 07:05:24 +0000
Message-ID: <344976.c2381138696@nixpkgs.nixlore.dev>
In-Reply-To: <344976@nixpkgs.nixlore.dev>
References: <344976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344976#issuecomment-2381138696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I also would not recommend installing devtools globally. You very often need also tools like c-compiler and linkers. It's better to load these in a nix-shell as they also need other environments to be set.
