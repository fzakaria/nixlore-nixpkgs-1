From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hl-log-viewer: init at 0.30.3
Date: Mon, 20 Jan 2025 19:48:18 +0000
Message-ID: <375147.rc1922800328@nixpkgs.nixlore.dev>
In-Reply-To: <375147.patch.875aa2ab4afe@nixpkgs.nixlore.dev>
References: <375147@nixpkgs.nixlore.dev> <375147.patch.875aa2ab4afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375147#discussion_r1922800328
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17808,6 +17808,11 @@
>      githubId = 939420;
>      name = "Petros Angelatos";
>    };
> +  petrzjunior = {
> +    github = "petrzjunior";
> +    githubId = 7000918;
> +    name = "Petr Zahradnik";
> +  };

This should be in a separate commit. Please see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
