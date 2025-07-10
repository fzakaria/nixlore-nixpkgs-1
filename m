From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbping: init at 0.6.1
Date: Thu, 10 Jul 2025 19:45:29 +0000
Message-ID: <369929.c3058809901@nixpkgs.nixlore.dev>
In-Reply-To: <369929@nixpkgs.nixlore.dev>
References: <369929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369929#issuecomment-3058809901
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a mismatch
> 
> ```shell
> warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
> error: hash mismatch in fixed-output derivation '/nix/store/c3p6dsg7bsbrbsg0241k3xx71isbswsb-nping-rs-0.4.0-vendor-staging.drv':
>          specified: sha256-oZ6/m8yczRnvFXeMcXEBM6WgyDA23jnlV78vqIxU17M=
>             got:    sha256-aPZ9A4IUOIhLhboTvbNTW5XoH99CZ159p3hfied7Anc=
> ```

Cannot reproduce it. Any infos about your test?
