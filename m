From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: warn about upcoming macOS version requirement
Date: Sun, 01 Sep 2024 14:08:12 +0000
Message-ID: <338695.c2323355549@nixpkgs.nixlore.dev>
In-Reply-To: <338695@nixpkgs.nixlore.dev>
References: <338695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338695#issuecomment-2323355549
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relevant good news as well: we might not be stuck with 11 as the max support level for much longer (which is preventing us from compiling, say, lima with vz support): [#101229 (comment)](https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-2282848787)

Yep, Randy’s SDK rework is going to make everything *vastly* nicer. Though I should point out that we also already have the 12.3 SDK as of https://github.com/NixOS/nixpkgs/pull/326406, which I used in the QEMU pull request I linked.
