From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 00:03:47 +0000
Message-ID: <392426.c2752802156@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2752802156
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you paste the output of the first two sets of tests (100b zeros, default options)?
> 
> This is what was included in my previous log posted here; are you referring to something different?

You can ignore that. I was just trying to figure out why debug instructions weren't being printed (they were).

I have added a `--fast` option to the test runner, which skips reproducibility tests (which I renamed from the less clear "regression" tests). See https://github.com/za3k/qr-backup/commit/e7d028eb4fddaa7f8628c88e1604d5e64f546389. No release is planned immediately -- my advice to use Python 3.10+ for tests/nix stands.
