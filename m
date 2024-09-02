From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Mon, 02 Sep 2024 11:15:55 +0000
Message-ID: <331610.rc1740742503@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.3ac0b617b418@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.3ac0b617b418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1740742503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zunclient/default.nix b/pkgs/development/python-modules/python-zunclient/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    sphinxHook
> +  ];
> +
> +  sphinxBuilders = [ "man" ];
> +
> +  # python-openstackclient is unused upstream
> +  # and will cause infinite recursion in openstackclient-full package.
> +  #

```suggestion
```
