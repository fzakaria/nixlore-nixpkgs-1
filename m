From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Wed, 16 Oct 2024 21:18:07 +0000
Message-ID: <327052.c2417983703@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2417983703
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg complains about a test failure on Mac:

```
       > xxx
       > (or (and true (not (not true))) (and true (not (not false)))) true
       > /nix/store/qkjcgnzm56frvkvsm4q66bf75bq9z6v2-stdenv-darwin/setup: line 1720: 71274 Segmentation fault: 11  ./test-z3 -a
       For full logs, run 'nix log /nix/store/yhglasr16smlyilskm2wy1s4n62bkqz6-z3-4.8.17.drv'.
error: building of '/nix/store/5jynspwpzb77mmgsl93amdrjj5s6m7jf-z3-4.13.3.drv^out' from .drv file timed out after 3600 seconds
error: build of '/nix/store/5jynspwpzb77mmgsl93amdrjj5s6m7jf-z3-4.13.3.drv', '/nix/store/yhglasr16smlyilskm2wy1s4n62bkqz6-z3-4.8.17.drv' failed
```
