From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clamav: fix tests on sandboxed Darwin
Date: Sun, 29 Jun 2025 11:50:05 +0000
Message-ID: <419567.c3016625840@nixpkgs.nixlore.dev>
In-Reply-To: <419567@nixpkgs.nixlore.dev>
References: <419567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419567#issuecomment-3016625840
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I'm not aware of an easy way to disable the failing test (short of a patch), this works on 25.05, and 24.11 is end-of-life in 2 days. So I think the "solution" is to simply not merge this, and then in 2 days the only supported version will build on all platforms with sandboxing. Sound good?
