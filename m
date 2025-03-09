From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuhaiin: init at 0.3.8
Date: Sun, 09 Mar 2025 19:17:36 +0000
Message-ID: <388488.rc1986399023@nixpkgs.nixlore.dev>
In-Reply-To: <388488.patch.28a422e6ad14@nixpkgs.nixlore.dev>
References: <388488@nixpkgs.nixlore.dev> <388488.patch.28a422e6ad14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388488#discussion_r1986399023
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuhaiin/package.nix b/pkgs/by-name/yu/yuhaiin/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "-X ${module}/version.Version=v${version}"
> +      "-X ${module}/version.GitCommit=${src.rev}"
> +      "-X ${module}/version.BuildDate=unknown"
> +    ];
> +
> +  meta = {
> +    description = "Proxy kit for Linux/Windows/MacOS";
> +    homepage = "https://github.com/yuhaiin/yuhaiin";

```suggestion
    homepage = "https://github.com/yuhaiin/yuhaiin";
    changelog = "https://github.com/yuhaiin/yuhaiin/releases/tag/v${version}";
```
