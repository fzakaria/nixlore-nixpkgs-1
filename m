From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.6.1 -> 1.7.0
Date: Thu, 30 Jan 2025 07:29:00 +0000
Message-ID: <377903.c2623739839@nixpkgs.nixlore.dev>
In-Reply-To: <377903@nixpkgs.nixlore.dev>
References: <377903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377903#issuecomment-2623739839
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks some packages like `dav1d`:

```
dav1d> buildPhase completed in 58 seconds
dav1d> Running phase: checkPhase
dav1d> mesonCheckPhase flags: --timeout-multiplier=0
dav1d> Meson test encountered an error:
dav1d> The test program '/build/source/build/tests/checkasm' does not exist. Cannot run tests before building them.
```

Switching to draft to understand how widespread it is.
