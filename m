From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: 0.9.6 -> 1.0.0-alpha.5
Date: Tue, 31 Oct 2023 16:59:32 +0000
Message-ID: <264362.r1706824776@nixpkgs.nixlore.dev>
In-Reply-To: <264362@nixpkgs.nixlore.dev>
References: <264362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264362#pullrequestreview-1706824776
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested for a while, also with larger directories and it seems fine so far. The only issue I encountered was that poppler complained about a locked database which could be solved by deleting my old cache (https://github.com/phiresky/ripgrep-all/issues/188), but given that clearing the cache as workaround is sufficient (and there seem to be quite a lot of changes), I'm fine with that.

The author claims that it's working fine for them and should generally be releasable, but they'd like to see if more problems come up. To me the current state seems good enough and the implementation in this PR is IMHO highly preferable over applying all the patches between 0.9.6 and now that fix known issues with adapters without the more complex changes that were the reason for a new major (which is the only other option left short of marking this as broken).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
