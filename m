From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Mon, 30 Sep 2024 21:20:24 +0000
Message-ID: <345452.rc1781746517@nixpkgs.nixlore.dev>
In-Reply-To: <345452.patch.cae3cbf6ee91@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.patch.cae3cbf6ee91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1781746517
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18400,6 +18400,11 @@
>      githubId = 56157634;
>      name = "Ruben Hönle";
>    };
> +  rubikcubed = {
> +    github = "rubikcubed";
> +    githubId = 91467402;
> +    name = "rubikcubed";
> +  };

Do you think you could squash the changes to the maintainer list into a single commit, `maintainers: add rubikcubed`?

On a side note since you're new: be careful not to rebase commits past your own. It tends to cause a mass ping, and would require you to reopen your PR. If you're not confident in your git fu, you might want to mark the PR as draft first. It will mitigate the mass ping despite an erroneous rebase.
