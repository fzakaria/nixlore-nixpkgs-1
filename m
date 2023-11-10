From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mev-boost: init at 1.6
Date: Fri, 10 Nov 2023 20:33:58 +0000
Message-ID: <266712.rc1389887859@nixpkgs.nixlore.dev>
In-Reply-To: <266712.patch.7aa1e441a5a0@nixpkgs.nixlore.dev>
References: <266712@nixpkgs.nixlore.dev> <266712.patch.7aa1e441a5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266712#discussion_r1389887859
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5034,6 +5034,12 @@
> [...]
>      githubId = 84442052;
>    };
> +  ekimber  = {
> +    email = "ekimber@protonmail.com";
> +    github = "ekimber";
> +    name = "Edward Kimber";
> +    githubId = 99987;
> +  };

This should be committed by itself and appear as the first commit in this pr.

The format for the commit should then be `maintainers: add ekimber`
