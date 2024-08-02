From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Fri, 02 Aug 2024 06:21:04 +0000
Message-ID: <331587.rc1701338841@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.2867f4106d27@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.2867f4106d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r1701338841
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2424,6 +2424,13 @@
> [...]
>    };
> +  behoof4mind = {
> +    name = "Denis Lavrushko";
> +    email = "dlavrushko@protonmail.com";
> +    github = "behoof4mind";
> +    githubId = 9162748;
> +    keys = [ { fingerprint = "F4B6 7C35 BD08 6C48 32C4  3140 4B5E 6DEB F81C EFB6"; } ];
> +  };

Please use a seperate commit `maintainers: add behoof4mind`
