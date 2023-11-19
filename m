From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scs: fix build; 3.2.3 -> 3.2.4
Date: Sun, 19 Nov 2023 00:06:06 +0000
Message-ID: <268178.rc1398291696@nixpkgs.nixlore.dev>
In-Reply-To: <268178.patch.eb942c46f774@nixpkgs.nixlore.dev>
References: <268178@nixpkgs.nixlore.dev> <268178.patch.eb942c46f774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268178#discussion_r1398291696
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1225,6 +1225,10 @@
>      githubId = 81317317;
>      name = "Anna Aurora";
>    };
> +  a-n-n-a-l-e-e = {
> +    github = "a-n-n-a-l-e-e";
> +    githubId = 150648636;
> +  };

As per the header in this file, the `name` field is required.
