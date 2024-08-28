From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: add README.md
Date: Wed, 28 Aug 2024 11:58:12 +0000
Message-ID: <337917.rc1734547488@nixpkgs.nixlore.dev>
In-Reply-To: <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
References: <337917@nixpkgs.nixlore.dev> <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337917#discussion_r1734547488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/README.md b/pkgs/applications/emulators/retroarch/README.md
> @@ -0,0 +1,68 @@
> [...]
> +recommended to set `GITHUB_TOKEN` to your GitHub's [Personal Access
> +Token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)
> +(PAT), otherwise the update will probably fail thanks to GitHub's API rate limit.
> +
> +## Using RetroArch with cores
> +
> +To create a custom RetroArch derivation with the cores you want (instead of
> +using `retroarchFull` that includes all cores), do something similar to the

```suggestion
using `retroarchFull` that includes all cores), you can use `.override`  like this
```
