From: "ppfeister" <ppfeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock: 0-unstable-2024-06-04 -> 0-unstable-2024-06-09
Date: Mon, 10 Jun 2024 01:59:25 +0000
Message-ID: <313395.c2157045382@nixpkgs.nixlore.dev>
In-Reply-To: <313395@nixpkgs.nixlore.dev>
References: <313395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313395#issuecomment-2157045382
X-GitHub-Login: ppfeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess Upstream merged.

Not sure if your build needs builds to succeed offline or not, but in case they do (as with rpms)...
`tox -e offline` will exclude those unit tests that require an internet connection.
If running pytest directly, rather than through tox, `pytest -m "not online"` will achieve the same.
