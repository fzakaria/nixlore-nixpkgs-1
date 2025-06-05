From: "dgramop" <dgramop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: Disable broken-on-darwin man pages output
Date: Thu, 05 Jun 2025 06:08:11 +0000
Message-ID: <413537.c2942893809@nixpkgs.nixlore.dev>
In-Reply-To: <413537@nixpkgs.nixlore.dev>
References: <413537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413537#issuecomment-2942893809
X-GitHub-Login: dgramop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right @bjornfor , that was a typo. sigrok transitively depends on sdcc and is what led me to this bug. I too am interested in sdcc - I have some fun 8051 microcontrollers in my cabinet that rely on the compiler.

- Amended my commit title & message (and the PR title too). I had gotten accustomed to autosquash merges, my bad
- I created tracking issue #414147, there is already an sdcc issue (https://sourceforge.net/p/sdcc/bugs/3848/)
- Amended commit with an explanatory comment, linked the upstream issue
