From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 20 Sep 2025 08:35:07 +0000
Message-ID: <394444.c3314799488@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3314799488
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the release schedule, this isn't super viable. emily wanted the hook to be removed (and did an amazing job both with the bump and the hook!), but it took time. If we were to run cmake 4 through its own jobset, we'd end up merging the bump in the last cycle before freeze, and that is just miserable. Given how little time and active maintainers we have available, a merge to staging was the best course of action. These failures aren't even particularly hard to fix, should be simple enough to fix up in a staging cycle.
