From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fawltydeps: init at 0.20.0
Date: Fri, 27 Jun 2025 16:46:16 +0000
Message-ID: <420483.rc2172442694@nixpkgs.nixlore.dev>
In-Reply-To: <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
References: <420483@nixpkgs.nixlore.dev> <420483.patch.591a9fba70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420483#discussion_r2172442694
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fawltydeps/package.nix b/pkgs/by-name/fa/fawltydeps/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Find undeclared and/or unused 3rd-party dependencies in your Python project";
> +    homepage = "https://tweag.github.io/FawltyDeps";
> +    license = lib.licenses.mit;
> +    mainProgram = "fawltydeps";
> +    maintainers = with lib.maintainers; [ aleksana ];

Feel free to add me as a maintainer.

```suggestion
    maintainers = with lib.maintainers; [ aleksana jherland ];
```
