From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-container-registry: Update maintainers
Date: Thu, 24 Apr 2025 10:40:04 +0000
Message-ID: <401350.rc2058080271@nixpkgs.nixlore.dev>
In-Reply-To: <401350.rc2058078214@nixpkgs.nixlore.dev>
References: <401350@nixpkgs.nixlore.dev> <401350.rc2058078214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401350#discussion_r2058080271
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
> @@ -35,13 +35,7 @@ buildGoModule rec {
> [...]
> -    maintainers =
> -      with maintainers;
> -      [
> -        leona
> -        yayayayaka
> -      ]
> -      ++ teams.cyberus.members;
> +    teams = with teams; [ gitlab cyberius ];

```suggestion
    teams = with teams; [ gitlab cyberus ];
```

Right that should fix it
