From: "WGrav01" <WGrav01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 17:43:33 +0000
Message-ID: <348184.rc1798469692@nixpkgs.nixlore.dev>
In-Reply-To: <348184.rc1797998117@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.rc1797998117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1798469692
X-GitHub-Login: WGrav01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22865,6 +22865,13 @@
> [...]
>      name = "Vladimír Zahradník";
>    };
> +  wgrav = {
> +    name = "wgrav";
> +    github = "wgrav01";
> +    githubId = 63617338;
> +    email = "wgrav01@protonmail.com";
> +    keys = [ { fingerprint = "YkN3idqlpd+bvHQWVdrstvgm/3aNFRLrb6sa9i3HC+M"; } ];

I use ssh to sign my commits, from my understanding I can't get a base16 fingerprint from that
