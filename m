From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sat, 22 Feb 2025 09:26:13 +0000
Message-ID: <365428.c2676117849@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2676117849
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> possibly messing with updates too as both packages now need to be updated at the same time

They had to be updated at the same time before, too. And that didn't work for auto-updates. That's the whole point of the discussion. Auto-update doesn't work when the packages are split and doesn't work when the packages are merged right now.

**But** as pointed out in https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2585310599, the chances that auto-update will work in the future are higher for the split case, because there is an open issue that would help this case when solved.

So my POV is: If the nixpkgs-update issue is solved eventually, do we really want to split the packages *another* time, after splitting and merging them again?

If anyone comes up with a way to auto-update them together, while they are in the same file - cool, I will be the first one to merge the merge.

> Generally it isn't a good idea to stand between maintainers and the packages they maintain without a good reason either.

This feels like you are trying to pressure me into merging something that I don't believe is the right thing. Where exactly am I "standing between maintainers and [their] packages"? I am not blocking this PR in any way, but the opposite of "blocking" is not "merging". To merge something, I need to be convinced that it's the right thing to do. Are you saying my approach is wrong?
