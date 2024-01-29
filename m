From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Mon, 29 Jan 2024 02:53:06 +0000
Message-ID: <282470.rc1469026068@nixpkgs.nixlore.dev>
In-Reply-To: <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1469026068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://peergos.org/";
> +    # peergos have agpt3 license, peergos-web-ui have gpl3, both are used
> +    license = [licenses.agpl3Only licenses.gpl3Only];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ raspher ];
> +  };
> +
> +  dontUnpack = 1;

```suggestion
  dontUnpack = true;
```
I guess we also want `dontBuild`.
