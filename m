From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Wed, 15 May 2024 08:10:55 +0000
Message-ID: <310468.rc1601160934@nixpkgs.nixlore.dev>
In-Reply-To: <310468.patch.1801fa8d7e7a@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev> <310468.patch.1801fa8d7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#discussion_r1601160934
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2986,6 +2986,18 @@
> [...]
>    };
> +  brsvh = {
> +    email = "bsc@brsvh.org";
> +    github = "brsvh";
> +    githubId = 63050399;
> +    keys = [
> +      {
> +        fingerprint = "7B74 0DB9 F2AC6 D3B22 6BC53 078D7 4502 D92E 0218";

still not correct (comment here again in case you missed [my last comment](https://github.com/NixOS/nixpkgs/pull/310468#discussion_r1597822279))
