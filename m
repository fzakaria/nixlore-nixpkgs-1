From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Mon, 07 Oct 2024 14:59:26 +0000
Message-ID: <347089.rc1790394249@nixpkgs.nixlore.dev>
In-Reply-To: <347089.patch.1bcd4549ffd3@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.patch.1bcd4549ffd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1790394249
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6474,6 +6474,13 @@
>      githubId = 46724898;
>      name = "Erik Backman";
>    };
> +  erikeah = {
> +    email = "";

```suggestion
```

Add or remove `email` so this isn't empty - this'll appear with the package on [search.nixos.org](https://search.nixos.org)!
