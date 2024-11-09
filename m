From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.2 -> 8.3
Date: Sat, 09 Nov 2024 05:06:05 +0000
Message-ID: <354568.r2425218604@nixpkgs.nixlore.dev>
In-Reply-To: <354568@nixpkgs.nixlore.dev>
References: <354568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354568#pullrequestreview-2425218604
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Agreed that we should indeed wait for 25.05.

Not checking `with` and `let` is fine I think. I skimmed through it and couldn't find stuff that could potentionally break. If there is, it's indeed a good opportunity to pin versions, like you said.

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>
