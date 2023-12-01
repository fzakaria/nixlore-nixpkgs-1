From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.2
Date: Fri, 01 Dec 2023 22:39:11 +0000
Message-ID: <268859.c1836873445@nixpkgs.nixlore.dev>
In-Reply-To: <268859@nixpkgs.nixlore.dev>
References: <268859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268859#issuecomment-1836873445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to disable that test and mark it flaky in a comment? Failures like this is annoying to restart on hydra.
