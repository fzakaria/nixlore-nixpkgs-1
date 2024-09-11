From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: override swig, not swig3
Date: Wed, 11 Sep 2024 21:33:26 +0000
Message-ID: <341230.c2344740860@nixpkgs.nixlore.dev>
In-Reply-To: <341230@nixpkgs.nixlore.dev>
References: <341230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341230#issuecomment-2344740860
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB 12 and 13 are already broken (on `aarch64-linux` at least); 14–17 work with SWIG 4 with no code changes. I don’t entirely understand why given the upstream patch, but it seems like we can just remove the conditional entirely and be left with no SWIG 3 users other than Gforth.

(Sorry for the only tangentially‐related noise on this PR. If you think the override approach here is the most maintainable thing going forward, let’s do that.)
