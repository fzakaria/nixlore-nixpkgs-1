From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.8.2 -> 0.9.0
Date: Thu, 20 Jun 2024 10:00:11 +0000
Message-ID: <320816.c2180290646@nixpkgs.nixlore.dev>
In-Reply-To: <320816@nixpkgs.nixlore.dev>
References: <320816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320816#issuecomment-2180290646
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version works on aarch64-darwin: https://hydra.nixos.org/job/nixpkgs/trunk/swtpm.aarch64-darwin

```
FAIL: test_tpm2_swtpm_cert
==========================

Test 1: OK
Test 2: OK
Test 3: OK
Test 4: OK
Error: unexpected serial number in cert
expected: 00ffffffffffffffffffffffffffffffffffffffff
actual  : 
FAIL test_tpm2_swtpm_cert (exit status: 1)
```
