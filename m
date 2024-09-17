From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: 2.5.1-unstable-2024-09-06 -> 2.5.1-unstable-2024-09-15
Date: Tue, 17 Sep 2024 17:59:50 +0000
Message-ID: <342211.c2356570733@nixpkgs.nixlore.dev>
In-Reply-To: <342211@nixpkgs.nixlore.dev>
References: <342211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342211#issuecomment-2356570733
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I don't think we are explicitly using aligned allocation in our code, just tbb does that internally. Will it work if we change to older version of tbb?

And not sure why the issue is triggering now instead of earlier when we did the thrust removal...
