From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-yaml: init at 1.26.1
Date: Wed, 14 May 2025 23:01:47 +0000
Message-ID: <406932.rc2089881240@nixpkgs.nixlore.dev>
In-Reply-To: <406932.patch.de481346433a@nixpkgs.nixlore.dev>
References: <406932@nixpkgs.nixlore.dev> <406932.patch.de481346433a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406932#discussion_r2089881240
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8285,6 +8285,12 @@
> [...]
>      keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
>    };
> +  folliehiyuki = {
> +    email = "folliekazetani@protonmail.com";
> +    github = "folliehiyuki";
> +    githubId = 67634026;
> +    name = "Hoang Nguyen";
> +  };

this will need to be a separate commit, please. It also needs to be the first commit in the PR.
