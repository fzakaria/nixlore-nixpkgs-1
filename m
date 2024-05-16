From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parinfer-rust-emacs: init at 0.4.6
Date: Thu, 16 May 2024 07:41:28 +0000
Message-ID: <310468.rc1602780992@nixpkgs.nixlore.dev>
In-Reply-To: <310468.patch.1801fa8d7e7a@nixpkgs.nixlore.dev>
References: <310468@nixpkgs.nixlore.dev> <310468.patch.1801fa8d7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310468#discussion_r1602780992
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2986,6 +2986,14 @@
>      githubId = 184563;
>      name = "Bruno Paz";
>    };
> +  brsvh = {
> +    email = "bsc@brsvh.org";
> +    github = "brsvh";
> +    githubId = 63050399;
> +    keys = [ { fingerprint = "7B74 0DB9 F2AC 6D3B 226B C530 78D7 4502 D92E 0218"; } ];

Still not correct, missing one space
