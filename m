From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 22:31:55 +0000
Message-ID: <419090.c2994492920@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994492920
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I don't know whether or not this is a kind of thing we as nixpkgs actually support, arbitrarily cross-compiling random big software packages...

I think I've heard storied about some old Qt version where they didn't build parts of the SDK during cross compilation because they assumed nobody would use aarch64 cross-compiled Qt Creator for an actual development. And then Apple's M1 came out. 

Besides some crazy situations like the one I just described and other critical errors like the one I have in this issue, would you agree cross-compiling arbitrary packages should most of the time be smooth? Packages from, say `mkDerivation` don't need any additional configuration to support cross-compilation, right?
