From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mus: change upstream src; migrate to by-name
Date: Tue, 28 Nov 2023 21:33:40 +0000
Message-ID: <270735.rc1408446168@nixpkgs.nixlore.dev>
In-Reply-To: <270735.patch.2a3d97bcb083@nixpkgs.nixlore.dev>
References: <270735@nixpkgs.nixlore.dev> <270735.patch.2a3d97bcb083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270735#discussion_r1408446168
X-GitHub-Login: otavio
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

I would appreciate some clarification on why the original maintainer was removed. Have you considered adding yourself as an additional maintainer or including @sfr as an extra maintainer? It seems like @sfr only maintains `mus`, but could potentially be helpful in a supporting role. Has @sfr confirmed their willingness to be dropped from the team?
