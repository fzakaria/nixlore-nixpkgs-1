From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Wed, 08 Oct 2025 13:52:55 +0000
Message-ID: <266880.c3381657543@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#issuecomment-3381657543
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**issue**: meta.description does not match rules

As per `pkgs/README.md`
``` nix
    # A short (one-line) description of the package.
    # This is displayed on search.nixos.org.
    # The general requirements of a description are:
    # - Be short, just one sentence.
    # - Be capitalized.
    # - Not start with definite (“The”) or indefinite (“A”/“An”) article.
    # - Not start with the package name.
    # - More generally, it should not refer to the package name.
    # - *** Not end with a period (or any punctuation for that matter). ***
    # - Provide factual information.
    # - Avoid subjective language.

    # - Wrong: 'libpng is a library that allows you to decode PNG images.'
    # - Right: 'Library for decoding PNG images'

    meta = {
            description = "Open source DocuSign alternative. Create, fill, and sign digital documents.";
            # <...>
    };
```
