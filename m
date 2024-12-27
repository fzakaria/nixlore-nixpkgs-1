From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Fri, 27 Dec 2024 11:41:15 +0000
Message-ID: <368177.r2523986842@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#pullrequestreview-2523986842
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've had a glance at the modified files and it generally LGTM.

Given that CI doesn't complain about any meta issues and that the script verifies that FODs have not have changed in any way, I'd say we're good to go.

To ease backports, could you run the script/do your manual fixups on stable too?  
24.11-only would be fine given that 24.05 will be EOL in a few days. I'd like a week of delay though in the off chance we do find anything anything wrong with this which should be a good trade-off w.r.t. breaking backports for the affected packages vs. seeing issues crop up.

I'm going to ask in the staging matrix channel on how they'd like to have this treewide handled as it does have potential for at least a handful of conflicts.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
