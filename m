From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Fri, 15 Nov 2024 23:25:47 +0000
Message-ID: <356310.rc1844659122@nixpkgs.nixlore.dev>
In-Reply-To: <356310.patch.1639c2db6cbe@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev> <356310.patch.1639c2db6cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#discussion_r1844659122
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7141,6 +7141,10 @@
>      githubId = 628359;
>      name = "Felix Singer";
>    };
> +  felixzieger = {
> +    name = "Felix Zieger";
> +    github = "felixzieger";

```suggestion
    github = "felixzieger";
    githubId = 67903933;
```
https://api.github.com/users/felixzieger

Please add email and matrix if possible as well.
