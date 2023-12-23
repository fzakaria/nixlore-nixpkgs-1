From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 03:07:30 +0000
Message-ID: <276158.rc1435451722@nixpkgs.nixlore.dev>
In-Reply-To: <276158.r1795379233@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.r1795379233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435451722
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14122,6 +14122,11 @@
>      githubId = 15645854;
>      name = "Brad Christensen";
>    };
> +  paulsmith = {
> +    github = "paulsmith";
> +    name = "Paul Smith";
> +    githubId = 1210;
> +  };

please add either email and/or matrix, so other maintainer are able to contact you directly.
And make it it's own commit called `maintainers: add paulsmith`
