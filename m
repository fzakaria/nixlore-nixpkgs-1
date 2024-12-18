From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: get src from repo, unpin cython_0
Date: Wed, 18 Dec 2024 17:46:47 +0000
Message-ID: <353367.c2551929816@nixpkgs.nixlore.dev>
In-Reply-To: <353367@nixpkgs.nixlore.dev>
References: <353367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353367#issuecomment-2551929816
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, unfortunately that is not enough. gensim depends on scipy, which already updated to numpy 2 in staging-next. And it is no longer compatible with numpy 1.x.

The upstream upgrade to Numpy 2 https://github.com/piskvorky/gensim/pull/3563 seems to be progressing slowly.
