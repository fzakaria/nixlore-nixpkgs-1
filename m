From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meteor-git: init at 0.22.0 (and add self to maintainer-list.nix)
Date: Sun, 18 Aug 2024 08:53:01 +0000
Message-ID: <335282.rc1720927940@nixpkgs.nixlore.dev>
In-Reply-To: <335282.patch.b54552aa3fa5@nixpkgs.nixlore.dev>
References: <335282@nixpkgs.nixlore.dev> <335282.patch.b54552aa3fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335282#discussion_r1720927940
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14403,6 +14403,12 @@
>      githubId = 2287221;
>      name = "Andreas Zweili";
>    };
> +  nebunebu = {
> +    email = "neb.nebuchadnezzar@gmail.com";
> +    github = "nebunebu";
> +    githubId = "87451010";

`githubId` should be numeric, it currently breaks the ofborg-eval check
```suggestion
    githubId = 87451010;
```
