From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.4
Date: Sat, 27 Apr 2024 14:45:30 +0000
Message-ID: <303237.rc1581841514@nixpkgs.nixlore.dev>
In-Reply-To: <303237.patch.f2df620aaf23@nixpkgs.nixlore.dev>
References: <303237@nixpkgs.nixlore.dev> <303237.patch.f2df620aaf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303237#discussion_r1581841514
X-GitHub-Login: pbsds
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

please split this into a separate commit titled `maintainers: add kanielrkirby`
