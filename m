From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:00:58 +0000
Message-ID: <278454.rc1440427833@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.be1320f42857@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.be1320f42857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440427833
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10593,6 +10593,12 @@
> [...]
>      name = "Lionello Lunesu";
>    };
> +  litchipi = {
> +    email = "litchi.pi@proton.me";
> +    github = "litchipi";
> +    githubId = 61109829;
> +    name = "Litchi Pi";
> +  };

Please split this in a commit with title `maintainers: add litchipi`.
