From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update gauge plugins and add tests
Date: Fri, 30 Aug 2024 20:56:14 +0000
Message-ID: <335080.r2273489123@nixpkgs.nixlore.dev>
In-Reply-To: <335080@nixpkgs.nixlore.dev>
References: <335080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335080#pullrequestreview-2273489123
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM also ran `nix build .#gauge.tests.allPlugins` and nixpkgs-review

Result of `nixpkgs-review pr 335080` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- gaugePlugins.java
- gaugePlugins.ruby
- gaugePlugins.screenshot

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
