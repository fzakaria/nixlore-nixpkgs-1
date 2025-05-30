From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Fri, 30 May 2025 07:05:11 +0000
Message-ID: <412257.rc2115272922@nixpkgs.nixlore.dev>
In-Reply-To: <412257.patch.5bf3d72affe8@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.patch.5bf3d72affe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2115272922
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12230,6 +12230,11 @@
>      github = "joshniemela";
>      githubId = 88747315;
>    };
> +  joshprk = {
> +    name = "Joshua Park";
> +    github = "joshprk";
> +    githubId = 123624726;
> +  };

Split this change out to a separate commit *preceding* the main commit, titled `maintainers: add joshprk` (see the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions))
