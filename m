From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayfreeze: add jappie3 as maintainer
Date: Thu, 24 Oct 2024 11:35:35 +0000
Message-ID: <350921.rc1814805604@nixpkgs.nixlore.dev>
In-Reply-To: <350921.patch.2a128f0163d9@nixpkgs.nixlore.dev>
References: <350921@nixpkgs.nixlore.dev> <350921.patch.2a128f0163d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350921#discussion_r1814805604
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9733,6 +9733,12 @@
>      githubId = 3874017;
>      name = "Jappie Klooster";
>    };
> +  jappie3 = {
> +    name = "Jappie3";
> +    matrix = "@jappie:jappie.dev";
> +    github = "jappie3";

```suggestion
    github = "Jappie3";
```
