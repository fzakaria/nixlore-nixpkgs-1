From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `runNixOSTest` fails on Darwin (` tests.testers.runNixOSTest-example` fails to build)
Date: Mon, 18 Mar 2024 01:01:45 +0000
Message-ID: <294725.c2002699987@nixpkgs.nixlore.dev>
In-Reply-To: <294725@nixpkgs.nixlore.dev>
References: <294725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-2002699987
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The macOS support for NixOS tests only adds support for running them but not building them. You still need acces to a Linux builder to build those tests.

Does that mean, those derivations for testing firs got built on the host if not on the cache, and then run in the VM?
