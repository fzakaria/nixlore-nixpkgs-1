From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazysql: init at 0.1.8
Date: Sat, 15 Jun 2024 15:42:34 +0000
Message-ID: <303238.rc1641254873@nixpkgs.nixlore.dev>
In-Reply-To: <303238.patch.d64c825bedbf@nixpkgs.nixlore.dev>
References: <303238@nixpkgs.nixlore.dev> <303238.patch.d64c825bedbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303238#discussion_r1641254873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10191,6 +10191,12 @@
> [...]
>      name = "Mia Kanashi";
>    };
> +  kanielrkirby = {
> +    email = "kanielrkirby@runbox.com";
> +    github = "kanielrkirby";
> +    githubId = 77940607;
> +    name = "Kaniel Kirby";
> +  };

Could you split this change into a separate commit with message `maintainers: add kanielrkirby`?
