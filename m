From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazelisk: bazel binaries don't run in NixOS
Date: Tue, 07 May 2024 23:58:44 +0000
Message-ID: <309978.c2099494425@nixpkgs.nixlore.dev>
In-Reply-To: <309978@nixpkgs.nixlore.dev>
References: <309978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309978#issuecomment-2099494425
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I point people to the [Nix package versions project](https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=bazel). You can find a few more versions not listed there, for example you can get version 6.1.0 with `nix-shell -p bazel -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/be9859e8994910156989cb842a373541fde19bb1.tar.gz`
