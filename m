From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.7.4 -> 0.7.6
Date: Wed, 03 Apr 2024 07:32:55 +0000
Message-ID: <298295.c2033767908@nixpkgs.nixlore.dev>
In-Reply-To: <298295@nixpkgs.nixlore.dev>
References: <298295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298295#issuecomment-2033767908
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(heavily scope-reduced review)

Result of `nixpkgs-review pr 298295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- audacious
- libopenmpt
- libopenmpt.bin (libopenmpt.bin.bin ,libopenmpt.bin.dev)
- libopenmpt.dev (libopenmpt.dev.bin ,libopenmpt.dev.dev)

---

Works fine. Darwin also builds, after fixing https://github.com/NixOS/nixpkgs/pull/299321#issuecomment-2033740630 .
