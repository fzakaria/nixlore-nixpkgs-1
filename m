From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Fri, 06 Dec 2024 03:07:56 +0000
Message-ID: <330010.c2522026108@nixpkgs.nixlore.dev>
In-Reply-To: <330010@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#issuecomment-2522026108
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Thank you for your approval.

I rebased the feature branch to resolve conflicts, adopted the `mapAttrs`-based implementation from @roberth, and adjusted some wording in the argument documentation.

The `mapAttrs`-based implementation is shorter and more readable. Besides, `mapAttrs`, `attrValues`, and `concatStringsSep` are all backed by `builtins`, making it potentially more efficient (I haven't benchmarked it yet).
