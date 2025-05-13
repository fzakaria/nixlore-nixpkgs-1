From: "ErinvanderVeen" <ErinvanderVeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Tue, 13 May 2025 07:21:38 +0000
Message-ID: <393363.c2875340846@nixpkgs.nixlore.dev>
In-Reply-To: <393363@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#issuecomment-2875340846
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This at least works for me now. However, I do get this unfortunate warning.

```
❯ ./result/bin/clm test -o test.out
Compiling test
Generating code for test
Linking test
/nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1/bin/ld: warning: /tmp/cgoptBkzVYt: missing .note.GNU-stack section implies executable stack
/nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1/bin/ld: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
```
