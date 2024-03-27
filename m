From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-town: 11.1.0 -> 13.0.0
Date: Wed, 27 Mar 2024 14:45:53 +0000
Message-ID: <299342.rc1541267488@nixpkgs.nixlore.dev>
In-Reply-To: <299342.patch.5d346c6b3e10@nixpkgs.nixlore.dev>
References: <299342@nixpkgs.nixlore.dev> <299342.patch.5d346c6b3e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299342#discussion_r1541267488
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6879,6 +6879,15 @@
>      githubId = 1313787;
>      name = "Gabriella Gonzalez";
>    };
> +  gabyx = {
> +    email = "gnuetzi@gmail.com";
> +    github = "gabyx";
> +    githubId = "647437";

```suggestion
    githubId = 647437;
```

Should be an int.
