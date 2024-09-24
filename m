From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teams: create the Xen Project Team and rename instances of `Xen` to `Xen Project`.
Date: Tue, 24 Sep 2024 22:12:11 +0000
Message-ID: <344314.rc1774151237@nixpkgs.nixlore.dev>
In-Reply-To: <344314.patch.cba94260c853@nixpkgs.nixlore.dev>
References: <344314@nixpkgs.nixlore.dev> <344314.patch.cba94260c853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344314#discussion_r1774151237
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17548,6 +17554,12 @@
> [...]
>      name = "Raymond Douglas";
>    };
> +  rayne = {
> +    email = "rayne+nix@digitalrayne.net";
> +    github = "digitalrayne";
> +    githubId = 1829286;
> +    name = "Rayne";
> +  };

```suggestion
  rane = {
    email = "rane+nix@junkyard.systems";
    github = "digitalrane";
    githubId = 1829286;
    name = "Rane";
  };
```
