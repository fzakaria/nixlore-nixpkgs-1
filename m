From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-tr-extractor: init at 1.12.1
Date: Tue, 08 Jul 2025 09:18:38 +0000
Message-ID: <423433.rc2191951949@nixpkgs.nixlore.dev>
In-Reply-To: <423433.patch.c420b36d604b@nixpkgs.nixlore.dev>
References: <423433@nixpkgs.nixlore.dev> <423433.patch.c420b36d604b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423433#discussion_r2191951949
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27204,6 +27204,12 @@
> [...]
>      name = "William O'Hanley";
>    };
> +  woile = {
> +    email = "santiwilly@gmail.com";
> +    github = "woile";
> +    githubId = 2585816;
> +    name = "Santiago Fraire Willemoes";
> +  };

Maintainer entry should be added in a separate commit (in the same PR, don't open a new one) preceding the rest of the contributions
