From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 16:01:01 +0000
Message-ID: <395656.rc2027323250@nixpkgs.nixlore.dev>
In-Reply-To: <395656.patch.c6194afaed16@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.patch.c6194afaed16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2027323250
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20412,6 +20412,12 @@
>      githubId = 807447;
>      name = "Robert Scott";
>    };
> +  Rishabh5321 = {
> +    name = "Rishabh";
> +    email = "rishabh98818@gmail.com";
> +    github = "Rishabh5321";
> +    githubID = 40533251;

opinionated: I don't think this is a good idea to let newcomers being maintainers from a day to another. We need maintainers for sure, but we need people that already have some experience with Nix and into submitting PR against the project.
