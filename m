From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 08 Aug 2024 06:57:16 +0000
Message-ID: <330684.rc1708777810@nixpkgs.nixlore.dev>
In-Reply-To: <330684.r2227013404@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.r2227013404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1708777810
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6703,6 +6703,12 @@
>      name = "Sebastian Neubauer";
>      keys = [ { fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672"; } ];
>    };
> +  Flameopathic = {
> +    email = "flameopathic@gmail.com";
> +    github = "Flameopathic";
> +    githubID = 64027365;

```suggestion
    githubId = 64027365;
```

Seems to be a typo, this is what is causing the CI failures.
