From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-responses: init at 0.5.1
Date: Thu, 27 Jun 2024 08:23:36 +0000
Message-ID: <321862.rc1656690087@nixpkgs.nixlore.dev>
In-Reply-To: <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
References: <321862@nixpkgs.nixlore.dev> <321862.patch.bc28437f2c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321862#discussion_r1656690087
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Plugin for py.test response";
> +    homepage = "https://github.com/getsentry/pytest-responses";
> +    license = "licenses.apache2";
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    mainProgram = "pytest-reponses";
> +    platforms = lib.platforms.all;

Not needed

```suggestion
```
