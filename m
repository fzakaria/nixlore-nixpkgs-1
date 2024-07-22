From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 09:25:45 +0000
Message-ID: <324693.c2242499326@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2242499326
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @SigmaSquadron is there a functional way to deploy this on a NixOS host to test this or do we need to wait for Qubes tools?
> > 
> > 
> > Wait for #324911. -- @SigmaSquadron ([#324693 (comment)](https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2242495116))
> 
> In that case could you implement that as a part of this merge request so that we are not merging blind code that just builds in nixpkgs?

No. These commits were purposefully cherry-picked to allow for an easier time for reviewers of the package and reviewers of the module. See https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2211469481
