From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2, rename, reformat, add NIST tests
Date: Mon, 08 Jul 2024 14:00:18 +0000
Message-ID: <325294.c2214160502@nixpkgs.nixlore.dev>
In-Reply-To: <325294@nixpkgs.nixlore.dev>
References: <325294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325294#issuecomment-2214160502
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the test that fails on aarch64:
```
gnucobol> 843: runtime check: write to internal storage (1)    FAILED (run_misc.at:14180)
```
