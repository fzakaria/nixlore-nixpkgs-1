From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Wed, 24 Apr 2024 19:39:59 +0000
Message-ID: <306615.rc1578424968@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.33fd81c94851@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.33fd81c94851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1578424968
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19038,6 +19038,12 @@
>      githubId = 8904314;
>      name = "Konstantin Nick";
>    };
> +  sqlazer = {
> +    email = "me@sqlazer.com";
> +    github = "sdellysse";
> +    githubId = "293035";

```suggestion
    githubId = 293035;
```
To fix the CI check that is failing
