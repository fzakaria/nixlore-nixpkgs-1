From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Tue, 15 Oct 2024 22:17:13 +0000
Message-ID: <348417.rc1802078457@nixpkgs.nixlore.dev>
In-Reply-To: <348417.patch.8de11d32de14@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.patch.8de11d32de14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1802078457
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3804,6 +3804,13 @@
>      githubId = 98980;
>      name = "Chmouel Boudjnah";
>    };
> +  chn = {

Update to the `maintainer-list` does not follow the [commit convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions):

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.

While you're at it, you can also make separate commits for formatting and adding maintainers to the package as you should:

> Create a commit for each logical unit.

Which makes things clearer.
