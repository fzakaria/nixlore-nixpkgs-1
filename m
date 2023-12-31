From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdpmake: init at 1.4.1
Date: Sun, 31 Dec 2023 12:05:02 +0000
Message-ID: <276732.rc1438873089@nixpkgs.nixlore.dev>
In-Reply-To: <276732.patch.cd3a15fdd670@nixpkgs.nixlore.dev>
References: <276732@nixpkgs.nixlore.dev> <276732.patch.cd3a15fdd670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276732#discussion_r1438873089
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5437,6 +5437,15 @@
> [...]
> +    name = "EOWNERDEAD";
> +    email = "eownerdead@disroot.org";
> +    github = "eownerdead";
> +    githubId = 141208772;
> +    keys = [{
> +      fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63";
> +    }];
> +  };

Please split this change into a separate commit: "maintainers: add eownerdead"
