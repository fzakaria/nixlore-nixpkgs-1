From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocmlir-rock: 6.0.2 -> 6.3.2
Date: Fri, 21 Feb 2025 00:17:39 +0000
Message-ID: <383761.c2673010495@nixpkgs.nixlore.dev>
In-Reply-To: <383761@nixpkgs.nixlore.dev>
References: <383761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383761#issuecomment-2673010495
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please prefer #367695 instead.

The build failure you encountered in `rocmlir-rock` is fixed by ROCm/rocMLIR@8f43885b05c8c398225c1b702570391f67dd65f9 and ROCm/rocMLIR@17a9ebe5c7878d62546d44c8889202aa05acd0db. I will open a PR that includes these two patches shortly.
