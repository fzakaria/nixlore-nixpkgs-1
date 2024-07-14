From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 14 Jul 2024 12:03:49 +0000
Message-ID: <326819.c2227321294@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2227321294
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have disabled for `libxcrypt` and `pcre` (let's hope they solve that at some point in the future as they're heavily used dependencies).. llvm has an ugly use of `hardeningDisabled` already.. let's see if we can get that tidied up in staging ahead of this... (#327093)
