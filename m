From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Bump jetbrains 2024.2
Date: Thu, 15 Aug 2024 05:47:30 +0000
Message-ID: <334777.c2290697908@nixpkgs.nixlore.dev>
In-Reply-To: <334777@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777#issuecomment-2290697908
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334777` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

Sanity tested datagrip and it works fine. Tested under X, someone might want to test under Wayland as i know this version of the IDEs contains stuff for wayland compatibility.
