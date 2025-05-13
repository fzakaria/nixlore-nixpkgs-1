From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 21:05:37 +0000
Message-ID: <406825.c2877940826@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2877940826
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some tests:
- union: https://github.com/winterqt/nixpkgs/actions/runs/15006316097
- no union: https://github.com/winterqt/nixpkgs/actions/runs/15006621903

Time difference compared to the OG action is negligible either way (and I suspect a good chunk of that difference in the no union case is 10s of seconds for copying Nixpkgs to the store twice).
