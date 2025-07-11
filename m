From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coredns: 1.11.3 -> 1.12.2
Date: Fri, 11 Jul 2025 12:56:21 +0000
Message-ID: <416006.c3062235865@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006#issuecomment-3062235865
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM - but why is it failing on `master`?

@drupol Still failing on master? It looks like it might have been fixed in go v1.24.4: https://github.com/golang/go/issues/73832
