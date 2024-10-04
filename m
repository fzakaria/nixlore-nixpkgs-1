From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 04 Oct 2024 04:50:19 +0000
Message-ID: <342961.c2392816676@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2392816676
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently running `nixpkgs-review pr 342961` (without --checkout commit), so it runs with the current latest master rebased on-top. This way we can further guarantee absolutely no problems with a merge.

On a side note, I will not be bumping the revisions again in this PR as I cannot commit to performing another massive round of rebuilds through `nixpkgs-review` again. At least know we can be 100% certain that this PR wasn't directly the cause of the evaluation failures.

paging @RossComputerGuy and @restoration578. Would my results be sufficient to merge this PR?
