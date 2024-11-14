From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5-mozc
Date: Thu, 14 Nov 2024 10:29:58 +0000
Message-ID: <355852.c2475979331@nixpkgs.nixlore.dev>
In-Reply-To: <355852@nixpkgs.nixlore.dev>
References: <355852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355852#issuecomment-2475979331
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build failure is caused by bazel, not fcitx5-mozc: https://hydra.nixos.org/build/278199434/nixlog/1/tail

It's currently being resolved here: https://github.com/NixOS/nixpkgs/pull/355723
