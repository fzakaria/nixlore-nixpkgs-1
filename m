From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Sun, 25 May 2025 20:04:21 +0000
Message-ID: <409968.r2866930860@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#pullrequestreview-2866930860
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general:
`rev = ` -> `tag = `
`sha256 = -> hash =`
`repo = pname` is banned, see https://github.com/NixOS/nixpkgs/issues/277994; you should copy and paste pname in this case instead of referencing the variable.

Have you considered closing this PR in favour of opening one PR per package?
Due to this being your first contribution(s), you're having to apply feedback given across multiple packages at once, which is slowing you / us down. It's also easier for prospective reviewers to submit their reviews (you'll likely need 2 reviewers)
