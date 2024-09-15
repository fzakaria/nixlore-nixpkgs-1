From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Sun, 15 Sep 2024 14:25:09 +0000
Message-ID: <328922.c2351616682@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#issuecomment-2351616682
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328922` at 5fa688f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python311Packages.tf2onnx

  3 packages failed to build:

- deja-dup
- duplicity <https://gist.github.com/natsukium/23c311b55ed5e9f96175bd677bec1e3a>
- duply

  13 packages built successfully:

- cpplint
- python311Packages.hikari
- python311Packages.hikari-crescent
- python311Packages.hikari-lightbulb
- python311Packages.pytest-harvest
- python311Packages.vyper
- python312Packages.hikari
- python312Packages.hikari-crescent
- python312Packages.hikari-lightbulb
- python312Packages.pytest-harvest
- vyper (python312Packages.vyper)
- terminator
- udocker
