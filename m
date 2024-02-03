From: "NeuerUser" <NeuerUser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel regression: keyboard issue with 6.6.13 and higher
Date: Sat, 03 Feb 2024 11:02:29 +0000
Message-ID: <286044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286044
X-GitHub-Login: NeuerUser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dell XPS 9350 laptop, i5-5200U CPU, nixos 23.11, kernel 6.6.13

Keyboard not working after suspend-resume. When suspend is initiated by closing the lid, keyboard does work after wakeup. Only when suspend is initiated via GUI or on CLI, keyboard is non-functional after resume. To get keyboard functional again, laptop must be turned-off completely.

The bug is a regression. Older kernel versions work without issue:
6.6.12: ok
6.6.13: not working
6.6.14: not working
6.1.74: ok
6.1.75: not working
6.7.x: not working

I tried several kernel options without success: i8042.noaux i8042.nomux i8042.probe_defer i8042.reset (a.o.)

I am a new user of nixos and still need to find out howto do things here (was already happy to find out howto test different kernel versions...).

Should this bug be reported here or better on bugzilla.kernel.org?

Thanks

Michael

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286044
