From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 04 Jun 2024 00:28:26 +0000
Message-ID: <314440.c2146346753@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2146346753
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Remove options for each setting value according to https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2145133671
- [X] Add `pkgs.radicle-node.tests.nixos-build.{checkConfig-success,checkConfig-failure}` to test `services.radicle.checkConfig`.
