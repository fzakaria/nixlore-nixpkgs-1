From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cloudinit: Enable cross compiling for cloudinit
Date: Sun, 15 Dec 2024 11:04:16 +0000
Message-ID: <364509.c2543826789@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509#issuecomment-2543826789
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened four separate PRs for these changes to make things faster:

https://github.com/NixOS/nixpkgs/pull/365220
https://github.com/NixOS/nixpkgs/pull/365328
https://github.com/NixOS/nixpkgs/pull/365329
https://github.com/NixOS/nixpkgs/pull/365330

I've dropped maturin changes since they need another approach and not really needed to fix cloud-init.
I've also added `Co-authored-by` where I've reused your changes.
