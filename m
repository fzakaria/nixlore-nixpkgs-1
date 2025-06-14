From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: SIGSEGV
Date: Sat, 14 Jun 2025 16:38:05 +0000
Message-ID: <412280.c2972863224@nixpkgs.nixlore.dev>
In-Reply-To: <412280@nixpkgs.nixlore.dev>
References: <412280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412280#issuecomment-2972863224
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suffer from the same problem on NixOS stable (25.05). Steps to reproduce:
1. Run `qutebrowser -T`
2. Open github.com
3. Wait ~1 second

This can be partially mitigated by applying suggestion from https://github.com/qutebrowser/qutebrowser/issues/8534#issuecomment-2781356373:
> maybe try `-s qt.force_software_rendering chromium`, though that will come with a performance impact.
