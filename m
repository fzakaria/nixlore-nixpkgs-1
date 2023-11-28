From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mus: change upstream src; migrate to by-name
Date: Tue, 28 Nov 2023 21:42:15 +0000
Message-ID: <270735.rc1408453207@nixpkgs.nixlore.dev>
In-Reply-To: <270735.rc1408446168@nixpkgs.nixlore.dev>
References: <270735@nixpkgs.nixlore.dev> <270735.rc1408446168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270735#discussion_r1408453207
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12740,6 +12740,13 @@
> [...]
>    };
> +  nbsp = {
> +    email = "aoife@enby.space";
> +    matrix = "@nbsp:enby.space";
> +    github = "enbyspace";
> +    githubId = 57151943;
> +    name = "aoife cassidy";
> +  };

@otavio Please note `githubId` has not changed: https://caius.github.io/github_id/#enbyspace. I can also personally attest this to be a simple name change as claimed.

@enbyspace was never `@sfr` on github, they were @solfisher.
