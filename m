From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning from clang when using ocaml
Date: Sat, 30 Mar 2024 17:39:38 +0000
Message-ID: <299972.c2028357115@nixpkgs.nixlore.dev>
In-Reply-To: <299972@nixpkgs.nixlore.dev>
References: <299972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299972#issuecomment-2028357115
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this warning doesn't come from Opam. IIUC it comes from cc-wrapper: https://github.com/NixOS/nixpkgs/blob/8e94a18639fecb4e8572298eb49dba72efae337d/pkgs/build-support/cc-wrapper/default.nix#L521-L522 My guess is that Opam is using your system's Clang as compiler, and it's showing those warnings.
