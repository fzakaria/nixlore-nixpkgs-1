From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_postman_10.18.6_=E2=86=92_10.22?=
Date: Fri, 09 Feb 2024 09:41:54 +0000
Message-ID: <287401.c1935609550@nixpkgs.nixlore.dev>
In-Reply-To: <287401@nixpkgs.nixlore.dev>
References: <287401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287401#issuecomment-1935609550
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation has sha256 hash inside each platform (linux.nix & darwin.nix). It would be wise to put architecture, OS, and sha256 dist matrix on the default.nix isn't it? So that everyone can overwrite easily.

By the way, this is the hash for x86 linux binary:

```
error: hash mismatch in fixed-output derivation '/nix/store/wak9126605j70rpsxvc50vjqjysv2cfr-postman-10.22.0.tar.gz.drv':
         specified: sha256-R6mejxuxSZv37nyjnt/oGvgqCw1pULCHCWnlw+pq8iY=
            got:    sha256-Ii6ScBPuYxyzH2cGSTuDlUFG3nS1rTLTGqXqVbz5Epo=
```
