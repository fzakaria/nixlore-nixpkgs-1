From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.3
Date: Fri, 13 Dec 2024 20:57:19 +0000
Message-ID: <354366.rc1884534844@nixpkgs.nixlore.dev>
In-Reply-To: <354366.rc1883550187@nixpkgs.nixlore.dev>
References: <354366@nixpkgs.nixlore.dev> <354366.rc1883550187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354366#discussion_r1884534844
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3198,6 +3198,13 @@
> [...]
>      name = "Brian Hicks";
>    };
> +  brianmay = {
> +    name = "Brian May";
> +    email = "brian@linuxpenguins.xyz";
> +    github = "brianmay";
> +    githubId = 112729;
> +    keys = [ { fingerprint = "D636 5126 A92D B560 C627  ACED 1784 577F 811F 6EAC"; } ];

I think I messed up in the rebasing. Now fixed.

(and hopefully enabled signing by default now)
