From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.lib.combineInputs: init
Date: Fri, 13 Jun 2025 12:24:57 +0000
Message-ID: <416246.c2970231276@nixpkgs.nixlore.dev>
In-Reply-To: <416246@nixpkgs.nixlore.dev>
References: <416246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416246#issuecomment-2970231276
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before having looked into it in detail I can say that I like this very much.

I don’t remember the exact details but I remember doing dirty things like applying head to `(shellFor { ... }).buildInputs` to get a `ghc.withPackages` which had everything I wanted …
