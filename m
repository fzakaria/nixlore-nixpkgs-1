From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bear: fix
Date: Sun, 14 Jan 2024 19:45:18 +0000
Message-ID: <279035.c1891052880@nixpkgs.nixlore.dev>
In-Reply-To: <279035@nixpkgs.nixlore.dev>
References: <279035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279035#issuecomment-1891052880
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like those cmake flags helped, except on x86_64-darwin. Not sure how to fix that. In any case, this is probably fine to merge.
