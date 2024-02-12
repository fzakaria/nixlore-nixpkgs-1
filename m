From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonCatchConflictsHook: scan $out, not sys.path (2)
Date: Mon, 12 Feb 2024 13:08:11 +0000
Message-ID: <287957.r1875200717@nixpkgs.nixlore.dev>
In-Reply-To: <287957@nixpkgs.nixlore.dev>
References: <287957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287957#pullrequestreview-1875200717
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just to recap for readers: Python 2.7 would still scan `sys.path` instead of the actual outputs. As the motivation of this PR are false-positives which mostly occur if you use pyproject.toml without setuptools, this seems ok for me - but happy to hear more opinions or even suggestions to for documentation :)

Code LGTM!

Reviewed-by: phaer <phaer@users.noreply.github.com>
