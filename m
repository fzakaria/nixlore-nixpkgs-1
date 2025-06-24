From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Tue, 24 Jun 2025 19:45:18 +0000
Message-ID: <419654.r2955051288@nixpkgs.nixlore.dev>
In-Reply-To: <419654@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#pullrequestreview-2955051288
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any obvious issues.

---

Unrelated:

The _size_ of the workflow step is starting to make me uncomfortable... maybe we can consider moving it into `ci/` in another PR, although that'd mean introducing a sparse checkout into this job :frowning: 

TBH, even moving the logic out of the workflow won't help _much_ for testing or maintaining it... It is so tightly coupled to the reality of github's APIs and nixpkgs' scale. So probably not worth it.
