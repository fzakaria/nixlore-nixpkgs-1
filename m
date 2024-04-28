From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argc: 1.14.0 -> 1.17.0
Date: Sun, 28 Apr 2024 19:33:37 +0000
Message-ID: <292869.r2027276641@nixpkgs.nixlore.dev>
In-Reply-To: <292869@nixpkgs.nixlore.dev>
References: <292869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292869#pullrequestreview-2027276641
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM code-wise.

I'm unable to run `nixpkgs-review` on my current setup (a borrowed laptop), but at least it builds on `x86_64-linux`.

The functionality tests seems to cover under the checkPhase from upstream. If so, a successful native build should guarantee that the result binary functions as expected.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
