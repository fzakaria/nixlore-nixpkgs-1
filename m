From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedds-cxx: init at v0.10.4
Date: Tue, 11 Jun 2024 21:10:15 +0000
Message-ID: <263036.rc1635484958@nixpkgs.nixlore.dev>
In-Reply-To: <263036.patch.f2568e413271@nixpkgs.nixlore.dev>
References: <263036@nixpkgs.nixlore.dev> <263036.patch.f2568e413271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263036#discussion_r1635484958
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10117,6 +10117,12 @@
>      githubId = 36448130;
>      name = "Michael Brantley";
>    };
> +  linbreux = {
> +    email = "linbreux@gmail.com";
> +    github = "linbreux";

```suggestion
    github = "Linbreux";
```

according to https://api.github.com/user/29354411
