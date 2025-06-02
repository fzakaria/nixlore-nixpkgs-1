From: "simmsb" <simmsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 02 Jun 2025 06:54:21 +0000
Message-ID: <395169.c2929097801@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2929097801
X-GitHub-Login: simmsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't repro the libarchive failure:
```
PASS: bsdcat_test
PASS: bsdunzip_test
PASS: bsdcpio_test
PASS: bsdtar_test
PASS: libarchive_test
============================================================================
Testsuite summary for libarchive 3.7.8
============================================================================
# TOTAL: 5
# PASS:  5
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
```

This is with `nixpkgs=github:NixOS/nixpkgs/8406224e30c258025cb8b31704bdb977a8f1f009`
