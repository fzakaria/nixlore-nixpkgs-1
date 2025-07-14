From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: enable NUMA in rts if supported
Date: Mon, 14 Jul 2025 10:35:41 +0000
Message-ID: <425052.c3068888091@nixpkgs.nixlore.dev>
In-Reply-To: <425052@nixpkgs.nixlore.dev>
References: <425052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425052#issuecomment-3068888091
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can actually eat this rebuild in conjunction with the one from staging-next which has been caused by the staging-next merge.
