From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Fri, 09 May 2025 15:52:29 +0000
Message-ID: <405626.rc2081974357@nixpkgs.nixlore.dev>
In-Reply-To: <405626.patch.a53f3b5f7e81@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.patch.a53f3b5f7e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2081974357
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17671,6 +17671,12 @@
> [...]
>      name = "nokazn";
>    };
> +  nomaterials = {
> +    email = "nomaterials@gmail.com";
> +    github = "no-materials";
> +    githubId = 16938952;
> +    name = "nomaterials";
> +  };

Could you please separate this out to another commit?
