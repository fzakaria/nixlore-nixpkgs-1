From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Tue, 08 Apr 2025 05:33:42 +0000
Message-ID: <317496.c2785270007@nixpkgs.nixlore.dev>
In-Reply-To: <317496@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#issuecomment-2785270007
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 92840dbee7996134ed0c47d94a7efba2ed556f34 `nixos/kafka: Moved existing test to subdirectory` caused minor `apacheKafka.tests` eval failure. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/397002
