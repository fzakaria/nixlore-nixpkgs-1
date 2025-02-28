From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Fri, 28 Feb 2025 21:23:43 +0000
Message-ID: <378845.rc1976024003@nixpkgs.nixlore.dev>
In-Reply-To: <378845.patch.c30c48bc5f64@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev> <378845.patch.c30c48bc5f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#discussion_r1976024003
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22628,6 +22628,11 @@
>      githubId = 506181;
>      name = "Peter Marheine";
>    };
> +  tarinaky = {
> +    github = "Tarinaky";
> +    githubId = 186027;
> +    name = "Tarinaky";
> +  };

Please add yourself as a maintainer in a separate commit.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for details.
