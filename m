From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 13:55:23 +0000
Message-ID: <341058.c2422537216@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2422537216
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comment was not inteded to make your lifer harder or to bikeshed.

> improving the DX for those doing the hard work of figuring out why this PR broke their stuff.

I've spent considerable time in qemu-vm and this is my main motivator. qemu-vm is brittle and breaks everything if you mess up even small things. It also lacks commentary and it's often hard to figure out why things were done and you can only revert to git-blame to figure out this *why*. 

If formatting changes and actual changes are in the same commit all this information is lost and you're left staring at a blank page.

> I'd prefer it if we don't format this for now

This is mostly because I have a few things cooking myself and this would produce a lot of merge conflicts. 

However, that's something I can easily live with as long as the formatting changes are in a separate commit. 

> I do it mainly to prevent spending time in PRs discussing formatting changes.

I fully support that and believe in that myself.

Thank your for making this a separate commit and adding it to git-blame-ignore-revs!
