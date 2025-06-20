From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check: run "checks" in one workflow
Date: Fri, 20 Jun 2025 08:06:57 +0000
Message-ID: <416369.c2990202901@nixpkgs.nixlore.dev>
In-Reply-To: <416369@nixpkgs.nixlore.dev>
References: <416369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416369#issuecomment-2990202901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the check seems to misunderstand the `staging-next-25.05` workflow.  It complains about perfectly clean merges that merged correct (even automatic) cherry-picks into `staging-25.05`.  It even complains about
> Merge remote-tracking branch 'origin/master' into staging-next-25.05


See basically any complaint in https://github.com/NixOS/nixpkgs/pull/418358#pullrequestreview-2944905048
