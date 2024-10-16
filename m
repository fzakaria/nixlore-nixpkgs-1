From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Wed, 16 Oct 2024 13:21:34 +0000
Message-ID: <346844.c2416826533@nixpkgs.nixlore.dev>
In-Reply-To: <346844@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#issuecomment-2416826533
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do very much appreciate your follow up here. Technically the issue of stability is a bit hairier than described in your last comment, though. It’s common to allow maintainers to modify PRs so that’s one way a PR might get changed by another person (even potentially force-pushed which would destroy the previous commit). Without checking whether you’ve allowed that on this current PR or not, there’s actually even another way that a commit could get blown away which is via a squash and merge. Given that your current PR is only one commit, I’m not recalling at the moment if a squash and merge would modify the hash of that commit or recognize there’s no point in doing so. 

All that just to state the ways a commit might not be stable until merged into the main branch in general (possible they don’t both apply in this case). 

Since the risk of the commit changing is low and I have been able to find precedent for merging a patch-pull just like this one (prior to acceptance upstream), I’m _not_ asking you to change this PR again 😄
