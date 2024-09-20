From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Fri, 20 Sep 2024 05:36:39 +0000
Message-ID: <343038.rc1768007638@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.245a23bd4ca7@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.245a23bd4ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1768007638
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12502,6 +12502,11 @@
>      githubId = 3044438;
>      name = "Lucas Savva";
>    };
> +  m1dugh = {
> +    email = "romain103paris@gmail.com";
> +    github = "m1dugh";
> +    githubId = 42266017;
> +  };

You need to set your name here. See CI breakage.
