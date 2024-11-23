From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 13:41:53 +0000
Message-ID: <358316.rc1855196561@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.97748fc9a517@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.97748fc9a517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855196561
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gama-tui/package.nix b/pkgs/by-name/ga/gama-tui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Manage your GitHub Actions from Terminal with great UI";
> +    homepage = "https://github.com/termkit/gama";
> +    changelog = "https://github.com/termkit/gama/releases";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

?

https://github.com/termkit/gama/blob/5063d35e48f3118fa793965fcbb931ef3b330f02/README.md?plain=1#L99
