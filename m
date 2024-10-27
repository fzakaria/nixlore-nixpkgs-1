From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 27 Oct 2024 16:17:07 +0000
Message-ID: <344922.rc1818133833@nixpkgs.nixlore.dev>
In-Reply-To: <344922.patch.87055703b362@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.patch.87055703b362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1818133833
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14508,6 +14508,12 @@
>      githubId = 38578268;
>      name = "Morgan Wolfe";
>    };
> +  mx2uller = {
> +    email = "mx2uller@proton.me";
> +    github = "mx2uller";
> +    githubId = 93703653;
> +    name = "Marko Muller";

```suggestion
    name = "Marko Müller";
```
I think we can handle unicode symbols here :)
