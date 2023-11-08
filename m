From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: fix build
Date: Wed, 08 Nov 2023 12:41:23 +0000
Message-ID: <266224.c1801814017@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224#issuecomment-1801814017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @robert-manchester
> 
> ```
> nixpkgs-review pr 266224
> ```
> 
> is passing for me now
> 
> is it possible that we had a regression in those 50 commits ?

i did not modify the PR to merge in master. there is one force push but that happened 5 min after i created the PR and I just put "" around the subshell. either you were triggering a different issue or there is something going on with your setup. either way, seems unrelated to this change.
