From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Thu, 07 Dec 2023 00:02:57 +0000
Message-ID: <271476.c1843897863@nixpkgs.nixlore.dev>
In-Reply-To: <271476@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#issuecomment-1843897863
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason this is marked draft?

Still learning the ropes of `nixpkgs`. Made this PR into a draft because it is dependent on [#265124](https://github.com/NixOS/nixpkgs/pull/265124) --- merged onto `staging`, now on [`staging-next`](https://nixpk.gs/pr-tracker.html?pr=265124) ---, ~but I could just change the base branch of this PR from `master` to `staging-next`, couldn't I?~

After reading [RFC 026](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md), it seems like it's a no go, as it states:

> There shall be the following branches:
>  
> - master is the main branch where all small deliveries go;
> - staging is branched from master and mass-rebuilds and other large deliveries go to this branch;
> - staging-next is branched from staging and only fixes to stabilize and security fixes shall be delivered to this branch. This branch shall be merged into master when deemed of sufficiently high quality.

Since this PR neither causes a mass-rebuild, is a security fix, nor seems to be `fix to stabilize`, it looks like its only place to be is here on `master`.

We may track its current branch through [nixpk.gs](https://nixpk.gs/pr-tracker.html?pr=265124), as @SuperSandro2000 stated in a prior conversation on this PR.
