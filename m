From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Sun, 23 Jun 2024 18:51:13 +0000
Message-ID: <274161.c2185268641@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2185268641
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the silence on this issue, folks. My attention was needed elsewhere. On the plus side: I now also have access to a `x86_64-linux` system for testing and can confirm that building the `idutils` package from this branch fails the `update-copyright` test.

What's curious is that `idutils` from this branch builds and passes the tests on `aarch64-darwin`. Any one have an idea what could cause the issue on linux?
