From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sat, 17 May 2025 20:21:07 +0000
Message-ID: <406825.c2888568813@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888568813
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! So the issue is that the `get-merge-commit` jobs got different merge commits, which obviously will fail. I guess we need to store the merge commit used for the first one, but I guess there's a chance that won't even exist by the time the second job runs?
