From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Sun, 10 Mar 2024 17:38:03 +0000
Message-ID: <294725.c1987304986@nixpkgs.nixlore.dev>
In-Reply-To: <294725@nixpkgs.nixlore.dev>
References: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-1987304986
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response!

> The macOS support for NixOS tests only adds support for running them but not building them. You still need access to a Linux builder to build those tests.

What's the difficulty to build NixOS tests on macOS? Isn't it just a QEMU virtual machine?
