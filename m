From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rq: fix duplicate disabled test in rq
Date: Fri, 26 Apr 2024 20:49:33 +0000
Message-ID: <307050.c2080100888@nixpkgs.nixlore.dev>
In-Reply-To: <307050@nixpkgs.nixlore.dev>
References: <307050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307050#issuecomment-2080100888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC it evals twice.  Once the base and once with the PR merged in &ndash; to get the rebuild amounts.
