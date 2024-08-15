From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: 21.0.3b465.3 -> 21.0.3b509.11
Date: Thu, 15 Aug 2024 05:36:30 +0000
Message-ID: <333421.c2290678567@nixpkgs.nixlore.dev>
In-Reply-To: <333421@nixpkgs.nixlore.dev>
References: <333421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333421#issuecomment-2290678567
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333421` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jetbrains.mps

  22 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

</details

MPS probably fails due to this commit being based on a rather old fork.
I have sanity tested one of the IDE (Datagrip specifically) under X, someone should probably also verify that things behave under Wayland.
