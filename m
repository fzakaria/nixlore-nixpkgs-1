From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reportbug
Date: Mon, 15 Jul 2024 06:51:02 +0000
Message-ID: <324605.c2227806697@nixpkgs.nixlore.dev>
In-Reply-To: <324605@nixpkgs.nixlore.dev>
References: <324605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324605#issuecomment-2227806697
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Mainly because it's focused on linux distributions that are based on the `apt` package manager (Debian, etc...) which are ALL `FHS compliant` so to make it work on NixOS it's more or less `nix`  business (patches while making derivation,binary wrapping) something like this.
