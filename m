From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: devendor OpenSSL from Rust packages
Date: Thu, 05 Sep 2024 14:12:27 +0000
Message-ID: <339805.c2331793301@nixpkgs.nixlore.dev>
In-Reply-To: <339805@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805#issuecomment-2331793301
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it might make sense to set `OPENSSL_NO_VENDOR` (and other ubiquitous vendoring variables) by default in the Rust hooks to help prevent this kind of thing before we actually fix Rust packaging?

Yes, I think it should be in cargoSetupHook.
