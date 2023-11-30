From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.githubkit: init at 0.10.7
Date: Thu, 30 Nov 2023 04:46:35 +0000
Message-ID: <271056.rc1410149600@nixpkgs.nixlore.dev>
In-Reply-To: <271056.patch.c1e629b52ad0@nixpkgs.nixlore.dev>
References: <271056@nixpkgs.nixlore.dev> <271056.patch.c1e629b52ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271056#discussion_r1410149600
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [ "githubkit" ];
> +
> +  meta = {
> +    description = "GitHub SDK for Python";
> +    homepage = "https://github.com/yanyongyu/githubkit";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Kranzes ];

```suggestion
    maintainers = with lib.maintainers; [ kranzes ];
```
