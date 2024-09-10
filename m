From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Tue, 10 Sep 2024 02:12:26 +0000
Message-ID: <336646.c2339472338@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2339472338
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure all buildInputs are required to build this package? For example libllvm seems weird as a buildInputs.

I'll admit, I didn't look as carefully as I should have at the dependencies; they are largely carried over from https://github.com/NixOS/nixpkgs/pull/29816. I have dropped the more-obviously bogus dependencies (`libllvm`, `libdrm`, `elfutils`, `libxcb`, `catch2`, `libxshmfence`, `xcbutilkeysyms`, `systemd`, `git`, and `breakpointHook`).

I believe I have also addressed your remaining feedback. Thanks again for your review!
