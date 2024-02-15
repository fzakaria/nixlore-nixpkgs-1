From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsjit: init at 1.3.0
Date: Thu, 15 Feb 2024 21:46:01 +0000
Message-ID: <281087.rc1491707447@nixpkgs.nixlore.dev>
In-Reply-To: <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
References: <281087@nixpkgs.nixlore.dev> <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281087#discussion_r1491707447
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -938,6 +938,12 @@
> [...]
>      }];
>    };
> +  alsvartr = {
> +    email = "nazarov.pn@gmail.com";
> +    github = "alsvartr";
> +    githubId = 205880;
> +    name = "Pavel Nazarov";
> +  };

```suggestion
  alsvartr = {
    email = "nazarov.pn@gmail.com";
    github = "alsvartr";
    githubId = 205880;
    name = "Pavel Nazarov";
  };
```
please split this into it's own commit called `maintainers: add alsvartr`
