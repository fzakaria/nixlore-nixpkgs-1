From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.bids-validator: fix build
Date: Mon, 11 Nov 2024 15:27:03 +0000
Message-ID: <353943.c2468440974@nixpkgs.nixlore.dev>
In-Reply-To: <353943@nixpkgs.nixlore.dev>
References: <353943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353943#issuecomment-2468440974
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure of `heudiconv` seems to be caused by `datalad`:
```
┃ │  ├─ ⚠ python3.12-datalad-1.1.3 failed with exit code 1 after ⏱ 12m20s in pytestCheckPhase
┃ ├─ ⏸ python3.12-heudiconv-1.2.0
```

I fixed `datalad` in #355222 (disabled a test).
