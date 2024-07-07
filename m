From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xnu: use unwrapped clang for MIGCC
Date: Sun, 07 Jul 2024 17:41:28 +0000
Message-ID: <324440.r2161898542@nixpkgs.nixlore.dev>
In-Reply-To: <324440@nixpkgs.nixlore.dev>
References: <324440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324440#pullrequestreview-2161898542
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I think this is what I asked for in one of my questions on the other PR. I'll run a build on x86_64-darwin to verify.

`libunistring` was broken on staging for a bit, so still running the build.
