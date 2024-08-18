From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.glyphslib: 6.7.2 -> 6.8.2
Date: Sun, 18 Aug 2024 21:42:35 +0000
Message-ID: <334577.c2295404759@nixpkgs.nixlore.dev>
In-Reply-To: <334577@nixpkgs.nixlore.dev>
References: <334577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334577#issuecomment-2295404759
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break the `fontmake` tests

```
        attributes = (
>           data.names.get(glyph_name)
            or data.alternative_names.get(glyph_name)
            or data.production_names.get(glyph_name)
            or {}
        )
E       AttributeError: 'list' object has no attribute 'names'

```
