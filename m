From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlstarlet: fix build
Date: Fri, 30 May 2025 17:01:49 +0000
Message-ID: <412407.r2881915267@nixpkgs.nixlore.dev>
In-Reply-To: <412407@nixpkgs.nixlore.dev>
References: <412407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412407#pullrequestreview-2881915267
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested by picking this and e258dc4b328fae867ff6db8876c31b5dc707ac79 onto master.
I can reproduce the build failure, and this PR does fix it. The patch being fetched is itself trivial, basically restoring old behavior.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
