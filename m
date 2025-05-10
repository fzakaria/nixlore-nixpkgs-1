From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Sat, 10 May 2025 06:26:37 +0000
Message-ID: <369972.c2868495632@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2868495632
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I've got my work up on a branch at my fork: https://github.com/GGG-KILLER/nixpkgs/tree/curl-impersonate-chrome

Still trying to get curl to build, however we use the official production releases and `curl-impersonate` uses the git tag (which is different and doesn't build using our `curl` derivation).

Can't work on this anymore for now so I'll continue it at some point. Temporarily, we *could* use the pre-built releases and patch the binaries to work in NixOS as an alternative.
