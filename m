From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightworks-2023.2: `version `OPENSSL_3.3.0' not found`
Date: Sun, 10 Nov 2024 23:38:41 +0000
Message-ID: <352255.c2466989132@nixpkgs.nixlore.dev>
In-Reply-To: <352255@nixpkgs.nixlore.dev>
References: <352255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352255#issuecomment-2466989132
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthr76 Just an FYI, if you need this in the short term, I flakified this: https://github.com/Tombert/lightworks-flake

It's running 2025.1, but it is trivial to change the versions if necessary. Just `nix run` it
