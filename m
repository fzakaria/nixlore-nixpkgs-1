From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: fix twisted version requirement & missing pkg_resources
Date: Sat, 28 Oct 2023 15:15:02 +0000
Message-ID: <263963.rc1375269191@nixpkgs.nixlore.dev>
In-Reply-To: <263963.patch.817ede9515c9@nixpkgs.nixlore.dev>
References: <263963@nixpkgs.nixlore.dev> <263963.patch.817ede9515c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263963#discussion_r1375269191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
> @@ -108,6 +111,11 @@ let
> [...]
>        openssh
>        glibcLocales
> +      pythonRelaxDepsHook
> +    ];
> +
> +    pythonRelaxDeps = [
> +    "Twisted"
>      ];

```suggestion
    pythonRelaxDeps = [ "Twisted" ];
```
