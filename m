From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 22:42:12 +0000
Message-ID: <296049.rc1527631234@nixpkgs.nixlore.dev>
In-Reply-To: <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527631234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    echo -e 'CORS_ALLOW_ORIGIN=${corsAllowOrigin}\n' >> ./.env
> +
> +    # give a more unique name to the binary
> +    # you would use this binary for the commands:
> +    # https://www.kimai.org/documentation/commands.html
> +    mv ./bin/console ./bin/${consoleCmd}
> +  '';
> +  buildInputs = [ pkgs.cacert pkgs.curl pkgs.git ];

```suggestion
  buildInputs = [ cacert curl git ];
```
