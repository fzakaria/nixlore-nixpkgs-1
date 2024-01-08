From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Mon, 08 Jan 2024 11:00:26 +0000
Message-ID: <273710.c1880784945@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#issuecomment-1880784945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used your PR as a reference point, HLS is now available for 9.8 on master. Let me know if there are any aarch64-darwin specific issues.

9.8 support in general should improve with Stackage LTS 22 being used in the future (see WIP changes on haskell-updates).
