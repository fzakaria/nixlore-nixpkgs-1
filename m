From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile-wrapped: 0.168.0 -> 0.169.0
Date: Tue, 05 Nov 2024 18:52:07 +0000
Message-ID: <349842.c2457927658@nixpkgs.nixlore.dev>
In-Reply-To: <349842@nixpkgs.nixlore.dev>
References: <349842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349842#issuecomment-2457927658
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the future we should prefer PRs like #349839 instead. Is there some way we can prevent @r-ryantm from opening PRs to upgrade `helmfile-wrapped` (instead of `helmfile`)?

Either way we shouldn't have merged this one as well as #349839. Looks like the latter ended up empty anyway... ref: https://github.com/NixOS/nixpkgs/commit/7da8d352624b68897298c8088b9420f2d049f8ed
