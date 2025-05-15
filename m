From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 09:34:04 +0000
Message-ID: <406825.c2883181897@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883181897
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure, yet, how merge-queues could avoid running eval on master. We need the comparison against master to set the correct labels and request reviewers, so we can't wait for themerge-queue there.

The merge-queue would compute the comparison before the commits are pushed to master. So you don't need to wait for the comparison to happen because it already happened before the commits are visible in the master branch. This works because github assets are assigned to commits and therefore they don't need to be uploaded for a specific branch.
