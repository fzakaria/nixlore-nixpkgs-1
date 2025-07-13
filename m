From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dupeguru
Date: Sun, 13 Jul 2025 19:58:13 +0000
Message-ID: <424849.c3067271089@nixpkgs.nixlore.dev>
In-Reply-To: <424849@nixpkgs.nixlore.dev>
References: <424849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424849#issuecomment-3067271089
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the sandbox module has been [removed from setuptools](https://setuptools.pypa.io/en/stable/history.html#v80-0-0).

Advice from https://github.com/arsenetar/dupeguru/issues/1302 suggests to use setuptools v79, which has been [tested to work](https://github.com/arsenetar/dupeguru/issues/1302#issuecomment-2919300820).
