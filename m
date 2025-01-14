From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.levenshtein: 0.26.0 -> 0.27.0
Date: Tue, 14 Jan 2025 09:29:26 +0000
Message-ID: <373668.r2549201402@nixpkgs.nixlore.dev>
In-Reply-To: <373668@nixpkgs.nixlore.dev>
References: <373668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373668#pullrequestreview-2549201402
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- I did a pass of just replacing `uint32_t` with the `char32_t` but there is some python generated c++ code in `levenshtein_cpp.pyx` which I can't seem to get cython to recognize a `char32_t`.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
