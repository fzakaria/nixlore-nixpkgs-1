From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Sun, 17 Nov 2024 18:07:20 +0000
Message-ID: <355685.c2481411472@nixpkgs.nixlore.dev>
In-Reply-To: <355685@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#issuecomment-2481411472
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break the manual:

```
nixos_render_docs.redirects.RedirectsError:
Identifiers present in the source must have a mapping in the redirects file.
    - ex-fetchgit-sparseCheckout

    This can happen when an identifier was added or renamed.
    Please update doc/redirects.json or nixos/doc/manual/redirects.json!

NOTE: If your Manual build passes locally and you see this message in CI, you probably need a rebase.
```
