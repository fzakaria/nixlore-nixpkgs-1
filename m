From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Tue, 08 Oct 2024 08:55:19 +0000
Message-ID: <334397.c2399259394@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2399259394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is a `$(nix-build -A qdigidoc)/bin/qdigidoc` from a current nixpkgs checkout? What's the exact store path and nixpkgs commit, so I can try to repro?
