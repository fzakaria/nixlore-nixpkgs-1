From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Fri, 06 Mar 2026 12:48:57 +0000
Message-ID: <363992.c4011567985@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-4011567985
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I have been inactive on this pr, I will be trying to get surfer issues that are mentioned in the comments here. Just reverted my source patching so this is at least working state. ~~I will update this to latest in a sec.~~ Updated. 

I am rethinking this a different way, to not over-complicate things while being a FOD (eg. patch all the git usages for now just to get this out).

I know it has been a year, pr's like these take a long time, I am working my absolute best to get this out now thanks to a couple pr's out of the way, please be more patient.

> why pgo is disabled?

Does zen-browser even have support for pgo?
