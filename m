From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] git-annex: apply workaround for test failure with git 2.50
Date: Fri, 29 Aug 2025 16:17:43 +0000
Message-ID: <424682.c3237568457@nixpkgs.nixlore.dev>
In-Reply-To: <424682@nixpkgs.nixlore.dev>
References: <424682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424682#issuecomment-3237568457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my bad.  The thing experienced on current `release-25.05` is a regression **caused by** this patch which we already have there.  https://git-annex.branchable.com/bugs/flaky_test_failure_add_dup/
