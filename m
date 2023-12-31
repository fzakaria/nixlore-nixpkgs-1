From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: init at unstable-2023-11-16
Date: Sun, 31 Dec 2023 14:32:10 +0000
Message-ID: <276437.rc1438892448@nixpkgs.nixlore.dev>
In-Reply-To: <276437.patch.cce77540a733@nixpkgs.nixlore.dev>
References: <276437@nixpkgs.nixlore.dev> <276437.patch.cce77540a733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276437#discussion_r1438892448
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14128,6 +14128,12 @@
> [...]
>      name = "Brad Christensen";
>    };
> +  patwid = {
> +    email = "patrick.widmer@tbwnet.ch";
> +    github = "patwid";
> +    githubId = 25278658;
> +    name = "Patrick Widmer";
> +  };

please split this into a separate commit called `maintainers: add patwid`
