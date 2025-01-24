From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix build on GCC14
Date: Fri, 24 Jan 2025 04:08:52 +0000
Message-ID: <368920.r2571601232@nixpkgs.nixlore.dev>
In-Reply-To: <368920@nixpkgs.nixlore.dev>
References: <368920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368920#pullrequestreview-2571601232
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM to fix build issues for now. Otherwise, exiting (or returning error when possible) on `asprintf` error sounds reasonable (though I suspect that there are other functions in `xar` with silently discarded errors).

I assume this also fixes #376178 (`"-Wno-error=incompatible-pointer-types`).

Reviewed-by: tie <tie@users.noreply.github.com>
