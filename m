From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Sat, 03 May 2025 22:35:04 +0000
Message-ID: <400644.c2848838776@nixpkgs.nixlore.dev>
In-Reply-To: <400644@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#issuecomment-2848838776
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this was fixed upstream with: https://github.com/mindflayer/python-mocket/pull/289/commits/937e6250e02aa30077bdafdf34bb84df37e891b9 so we can revert this PR on the next bump.
