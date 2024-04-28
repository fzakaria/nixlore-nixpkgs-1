From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.38 -> 0.40
Date: Sun, 28 Apr 2024 02:41:24 +0000
Message-ID: <297531.c2081299472@nixpkgs.nixlore.dev>
In-Reply-To: <297531@nixpkgs.nixlore.dev>
References: <297531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297531#issuecomment-2081299472
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds and passes tests on `x86_64-linux` and `aarch64-darwin`. Found that `pkgs.glasgow` does not build on macOS due to a test failure due to yosys synthesizing slightly less efficiently. It probably needs to be upgraded, and/or that test skipped.
