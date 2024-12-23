From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: init at 0.15.1
Date: Mon, 23 Dec 2024 02:39:52 +0000
Message-ID: <366799.rc1895175408@nixpkgs.nixlore.dev>
In-Reply-To: <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev> <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799#discussion_r1895175408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +
> +  vendorHash = "sha256-4mP5z3ZVlHYhItRjkbXvcOxVm6PuZ6viL2GHqzCH9tA=";
> +
> +  meta = {
> +    homepage = "https://www.getdnote.com/";
> +    description = "Simple command line notebook for programmers";
> +    changelog = "https://github.com/dnote/dnote/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/dnote/dnote/blob/cli-v${version}/CHANGELOG.md";
```
