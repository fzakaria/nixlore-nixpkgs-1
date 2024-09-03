From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 4.0.8.1874 -> 4.0.9.2244
Date: Tue, 03 Sep 2024 08:44:06 +0000
Message-ID: <338719.r2276794947@nixpkgs.nixlore.dev>
In-Reply-To: <338719@nixpkgs.nixlore.dev>
References: <338719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338719#pullrequestreview-2276794947
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, reproduced the hashes after refactoring updateScript to avoid running `nix build` for fetch-deps. I plan to merge this PR in the evening, thank you!

Current updateScript does indeed complete, but takes >10m which is a bit more than I could tolerate 😅

Reviewed-by: tie <tie@users.noreply.github.com>
