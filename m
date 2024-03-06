From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 06 Mar 2024 11:37:35 +0000
Message-ID: <293722.rc1514319614@nixpkgs.nixlore.dev>
In-Reply-To: <293722.patch.a2c86c862fba@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.patch.a2c86c862fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1514319614
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14474,7 +14474,12 @@
> [...]
>      name = "Onur Ozkan";
> -    email = "contact@onurozkan.dev";
> +    email = "contact@onurozkan.dev";anirrudh = {
> +    email = "anik597@gmail.com";
> +    github = "anirrudh";
> +    githubId = 6091755;
> +    name = "Anirrudh Krishnan";
> +  };

It seems that these are accidental changes, can you look into this, @savedra1?
