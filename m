From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 22 Dec 2025 21:49:41 +0000
Message-ID: <422308.c3684292090@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#issuecomment-3684292090
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uri should be in optionals 8.5+ the same as lexbor as it was introduced in php 8.5

This doesn't answer my question though.

```
❯ ~/Projects/nixpkgs push-yzozlvtlorrx → readlink result             
/nix/store/lvj1dawhxrfam8xdqdzib3rwja1himkw-php-uri-8.5.1
❯ ~/Projects/nixpkgs push-yzozlvtlorrx → tree result/
result
└── lib
    └── php
        └── extensions
```

How is this package serving __any__ value? This is literally an empty directory and nothing else.

Assuming this actually made a difference for you, we should carefully investigate what happened because we're clearly not understanding what's going on currently.
