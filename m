From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oncall: Add patch for Falcon 4 support
Date: Sat, 17 May 2025 21:26:52 +0000
Message-ID: <407263.r2848403196@nixpkgs.nixlore.dev>
In-Reply-To: <407263@nixpkgs.nixlore.dev>
References: <407263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407263#pullrequestreview-2848403196
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You didn't really fix the issue, the patch url will still be garbage collected when for what ever reason you rebase your changes in the pr. I went ahead and also added a branch to track that commit so it should be somewhat safe now. But Please keep this in mind for future changes to nixpkgs. Such changes should be generally vendored according to [README.md#patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches). But i won't insist on it due to the patches insane size.

Reviewed-by: kuflierl <kuflierl@users.noreply.github.com>
