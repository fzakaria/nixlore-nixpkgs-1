From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sun, 05 Oct 2025 12:22:07 +0000
Message-ID: <387986.r3302375097@nixpkgs.nixlore.dev>
In-Reply-To: <387986@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#pullrequestreview-3302375097
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, could you squash the noop commit and fix the commit titles? Something like this:

```
datalad: add malik to maintainers
datalad: add git-annex to PATH in wrapper
datalad: 1.2.0 -> 1.2.1
```

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
