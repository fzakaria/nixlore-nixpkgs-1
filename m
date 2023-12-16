From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend lockfiles are fetched rather than vendored
Date: Sat, 16 Dec 2023 02:38:06 +0000
Message-ID: <273487.c1858688188@nixpkgs.nixlore.dev>
In-Reply-To: <273487@nixpkgs.nixlore.dev>
References: <273487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273487#issuecomment-1858688188
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if you create a PR with the lockfile and a different person does the next update
> 
> That means upstream is active but unwilling to merge a lockfile. That is grounds for vendoring

I find that confusing given the original PR desc says

> create a gist and fetchurl it if upstream does/can not accept contributions

What is the intended action if upstream doesn't respond to PRs?

----

> We could have an extra repo which sole purpose is to fetchurl files

If we did that, I don't think it would address either of the problems mentioned in the desc. If anything, it becomes more work to review or contribute to nixpkgs,as contributors would be sending PRs to multiple repos, and the same for reviews. Unless you are envisioning a different process
