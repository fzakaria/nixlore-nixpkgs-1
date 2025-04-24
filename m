From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.8.33 -> 0.8.34
Date: Thu, 24 Apr 2025 15:45:49 +0000
Message-ID: <398967.r2791704195@nixpkgs.nixlore.dev>
In-Reply-To: <398967@nixpkgs.nixlore.dev>
References: <398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398967#pullrequestreview-2791704195
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested and working with a real USB3Vision camera on aarch64-darwin and x86_64-linux.

Testing reminded that I never got around to fixing sandboxed Darwin. Sorry for the hassle, but please add `__darwinAllowLocalNetworking = true; # needed for fakegv tests` around e.g. line 84, then I will approve.
