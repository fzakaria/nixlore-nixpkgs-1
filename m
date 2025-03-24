From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Mon, 24 Mar 2025 11:21:55 +0000
Message-ID: <362414.c2747785575@nixpkgs.nixlore.dev>
In-Reply-To: <362414@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#issuecomment-2747785575
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions make sense to me :+1: But will need some time to implement. Also looks like 8.0.1->8.1.1 bump broke `enableNixHacks` patch and `buildBazelPackage` compatibility, will see how to fix and make it work with say `bazelbuild/examples` repo which'd also serve as a test. Maybe will need to implement `vendor`  flow used in `bazel_8` build for `buildBazelPackage`
