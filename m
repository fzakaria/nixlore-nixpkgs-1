From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 22:00:37 +0000
Message-ID: <366007.rc1889283293@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.625f4b9a80dc@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.625f4b9a80dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889283293
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12638,6 +12638,11 @@
>      github = "lenivaya";
>      githubId = 49302467;
>    };
> +  lennartrth = {
> +    name = "Lennart rth";
> +    github = "lennart-rth";
> +    githubId = 80266866;
> +  };

Please separate this into another commit *preceding* the main one, titled `maintainers: add lennart-rth`
