From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: bump elisp packages
Date: Sat, 31 May 2025 05:31:33 +0000
Message-ID: <412569.r2883423196@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569#pullrequestreview-2883423196
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
As a side note, I think this is maybe the biggest diff I’ve ever come across.
Since this churn is inevitable, I wonder if we could perhaps avail ourselves of a tool that would produce a nice report showing that:
- The only differences are newer versions
- List the new packages
- List the dropped packages
Thoughts?

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
