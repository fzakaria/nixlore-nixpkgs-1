From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Wed, 05 Feb 2025 03:33:21 +0000
Message-ID: <379452.rc1942199189@nixpkgs.nixlore.dev>
In-Reply-To: <379452.patch.d0c3b639ecfc@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.patch.d0c3b639ecfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1942199189
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16030,6 +16030,12 @@
> [...]
>      name = "Nadrieril Feneanar";
>    };
> +  naelstrof = {
> +    email = "naelstrof@gmail.com";
> +    github = "naelstrof";
> +    githubId = 1131571;
> +    name = "naelstrof";
> +  };

this needs to be in a separate commit. It should also be the first commit. Otherwise LGTM.
