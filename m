From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] splice.nix: inherit from lib
Date: Tue, 10 Sep 2024 18:27:57 +0000
Message-ID: <341067.c2341724879@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067#issuecomment-2341724879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failed and of course it's QT.... https://gist.github.com/GrahamcOfBorg/f132dfbaac921f6172f0728c8b4c13df

I'll just do try `in (checked pkgs).pkgsCross.aarch64-multiplatform` instead of always splicing.
