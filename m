From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: provide explicit tmpfiles.d directory
Date: Sun, 20 Apr 2025 06:10:22 +0000
Message-ID: <398347.c2817017145@nixpkgs.nixlore.dev>
In-Reply-To: <398347@nixpkgs.nixlore.dev>
References: <398347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398347#issuecomment-2817017145
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cryptsetup> Device wipe error, offset 4096.
cryptsetup> Cannot wipe header on device luks-test.
cryptsetup> FAILED backtrace:
cryptsetup> 239 ./compat-test
cryptsetup> FAIL: compat-test
```
Flaky test?
