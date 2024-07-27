From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: fix tests with qemu 9 without enabling ACPI
Date: Sat, 27 Jul 2024 19:08:15 +0000
Message-ID: <330164.c2254230251@nixpkgs.nixlore.dev>
In-Reply-To: <330164@nixpkgs.nixlore.dev>
References: <330164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330164#issuecomment-2254230251
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this not fixed by #321975?

Oh true. I was running an old version and didn't have that.
Anyhow, this version would be closer to the original tests since it runs with ACPI disabled. Not sure if this makes any difference for Solo5 testsuite. Up to you.
