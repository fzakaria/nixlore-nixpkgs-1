From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 26 Oct 2024 13:23:50 +0000
Message-ID: <294489.rc1817851111@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.f10c51a7ac3d@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.f10c51a7ac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1817851111
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15626,6 +15626,12 @@
>      githubId = 30374463;
>      name = "Michal S.";
>    };
> +  notthebee = {
> +    email = "moe@notthebe.ee";
> +    github = "notthebee";
> +    githubId = 30384331;

Please factor out this hunk into a "maintainers: add notthebee" commit, and order it before the "nixos/duckdns: init module" commit.
