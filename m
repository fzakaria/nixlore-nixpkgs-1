From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: fix deprecation warning and add darwin compatibility
Date: Mon, 20 Nov 2023 12:30:04 +0000
Message-ID: <268420.c1818976721@nixpkgs.nixlore.dev>
In-Reply-To: <268420@nixpkgs.nixlore.dev>
References: <268420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268420#issuecomment-1818976721
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should ideally submit these changes upstream and refer to those upstream patches in the nix packaging, instead of having a purely 'local' patch.
> 
> Otherwise LGTM.

I would tend to agree with you, but I couldn't find a patch for these upstream. The repo for `pastebinit` itself has not been updated since 2016 and most of the bug reports remain unanswered. However, I just realized that [Ubuntu maintains it's own version of `pastebinit`](https://launchpad.net/ubuntu/+source/pastebinit) (instead of https://launchpad.net/pastebinit/).

Do you think we should use the Ubuntu version as the new upstream?
