From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/woodpecker-server: change type of environmentFile to list of paths
Date: Sat, 28 Oct 2023 00:04:54 +0000
Message-ID: <262781.c1783625780@nixpkgs.nixlore.dev>
In-Reply-To: <262781@nixpkgs.nixlore.dev>
References: <262781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262781#issuecomment-1783625780
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Allowing edits by maintainers
>
> > If checked, users with write access to NixOS/nixpkgs can add new commits to your woodpecker branch. 

hm yeah this reads like it only allows edits if you have commit rights.

I'm not quite sure where you want me to add that:
> coercedTo str (f: [ f ]) list

in the apply module option?
