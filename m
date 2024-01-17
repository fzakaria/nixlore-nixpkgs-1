From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeacus: init at 2.1.1
Date: Wed, 17 Jan 2024 10:49:54 +0000
Message-ID: <281396.rc1455231987@nixpkgs.nixlore.dev>
In-Reply-To: <281396.patch.f5bfe6957ac3@nixpkgs.nixlore.dev>
References: <281396@nixpkgs.nixlore.dev> <281396.patch.f5bfe6957ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281396#discussion_r1455231987
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeacus/package.nix b/pkgs/by-name/ae/aeacus/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # Tests require network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Vulnerability remediation scoring system";
> +    homepage = "https://github.com/elysium-suite/aeacus";
> +    CHANGELOG = "https://github.com/elysium-suite/aeacus/releases/tag/v${VERSION}";

```suggestion
    CHANGELOG = "https://github.com/elysium-suite/aeacus/releases/tag/v${version}";
```
