From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Mon, 02 Jun 2025 06:13:13 +0000
Message-ID: <412535.c2928973959@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2928973959
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A change as big as this must be done with a script that is 1:1 reproducible.
> 
> If the entire PR is partly scripted, partly manual, then those must be separate commits. Thus, the reviewer could manually check the manual changes and automatically reproduce the other part.
> 
> However, the automatically created part needs to be rather simple and not do anything bad - aka it should not need to be "fixed" by the manual part. Otherwise, you'd again need to go through the whole automatically created part to check whether everything was fixed...

Hi,

This PR is automatic with the script. There's no more manual intervention.
The proof is that yesterday I completely redid the PR from scratch.
Because manually correcting it takes more time than simply applying the script.

Best Regards
