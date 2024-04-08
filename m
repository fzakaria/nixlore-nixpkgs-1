From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 07:44:31 +0000
Message-ID: <302488.rc1555366077@nixpkgs.nixlore.dev>
In-Reply-To: <302488.patch.2ac1517a6b5a@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.patch.2ac1517a6b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555366077
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15324,6 +15324,12 @@
>      githubId = 1368952;
>      name = "Pedro Lara Campos";
>    };
> +  peefy = {

Please add yourself to the maintainer list in a separate commit, as described in the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers).

You can `git reset origin/master`, then create 2 separate commits, and force-push to rewrite the current commit history of this branch with `git push --force-with-lease` to do so.
