From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removal of outdated / unused labels
Date: Thu, 26 Jun 2025 11:53:11 +0000
Message-ID: <419944.c3008219444@nixpkgs.nixlore.dev>
In-Reply-To: <419944@nixpkgs.nixlore.dev>
References: <419944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419944#issuecomment-3008219444
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For ofborg:
> 
> Ah, ok, I see. This certainly was more important back when ofborg wasn't able to build everything anyway. Do you think this is still useful today?

> If the title of a PR begins with `WIP:`, contains `[WIP]` anywhere, or has the `2.status: work-in-progress` label, its packages are not built automatically. Note: Marking a PR as a draft does not prevent automatic builds.

If we remove the label (which I'm fine with) we should update the wording in ofborg's README to not mention it. I've opened https://github.com/NixOS/ofborg/pull/707.
