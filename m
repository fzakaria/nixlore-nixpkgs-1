From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.nix-misc: split from nixosTests.misc
Date: Tue, 04 Jun 2024 11:47:37 +0000
Message-ID: <315927.c2147330591@nixpkgs.nixlore.dev>
In-Reply-To: <315927@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927#issuecomment-2147330591
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke eval, because the misc test wasn't removed from the tested set.
> 
> ```
> {UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.misc.default.x86_64-linux: does not exist
> nixos.tests.misc.default.aarch64-linux: does not exist
>  at /nix/store/fncb6n480apg2y1jdzf94ivlw9dd88nr-hydra-perl-deps/lib/perl5/site_perl/5.38.2/Catalyst/Model/DBIC/Schema.pm line 526
> ```

Ah just `.default` suffix has to be removed
