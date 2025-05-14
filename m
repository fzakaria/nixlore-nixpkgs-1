From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:29:55 +0000
Message-ID: <406825.c2881627681@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2881627681
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Though I guess that begs the question: is GHA doing some weird shenanigans so that #406852 ran in both contexts _before_ the PR was merged? I guess it's looking at both the target branch _and_ the PR to determine whether to run a job in what contexts?!
> 
> Each workflow now triggers on two events. `pull_request_target` as before and `pull_request`. The latter only when the respective workflow file has changed. In this case, the same job is run twice in the PR - once for each context. And yes, that's before merge.

Yes, but now `release-checks` is triggering, so I guess it's also *after* merge?
