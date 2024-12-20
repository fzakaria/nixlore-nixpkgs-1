From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mim_solvers: fix build
Date: Fri, 20 Dec 2024 11:09:39 +0000
Message-ID: <365910.c2556788897@nixpkgs.nixlore.dev>
In-Reply-To: <365910@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910#issuecomment-2556788897
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, your screenshot is not what I see in this PR on dfd015fc4e438153ad42261b93923628bdbabc71. What I see is:
```
        --replace-fail "assert ddp1.qp_iters == ddp2.qp_iters" "assert pytest.approx(ddp1.qp_iters) == ddp2.qp_iters"
```

Did you forget to push or something like that ?
