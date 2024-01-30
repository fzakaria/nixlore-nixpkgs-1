From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn-berry: 4.0.1 -> 4.1.0
Date: Tue, 30 Jan 2024 06:37:16 +0000
Message-ID: <275387.rc1470658108@nixpkgs.nixlore.dev>
In-Reply-To: <275387.patch.b4aa3fab8764@nixpkgs.nixlore.dev>
References: <275387@nixpkgs.nixlore.dev> <275387.patch.b4aa3fab8764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275387#discussion_r1470658108
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4698,6 +4698,11 @@
>      githubId = 32810399;
>      name = "Diffumist";
>    };
> +  DimitarNestorov = {
> +    name = "Dimitar Nestorov";
> +    github = "DimitarNestorov";
> +    githubId = 8790386;
> +  };

please put this in it's own commit called `maintainers: add DimitarNestorov`.
