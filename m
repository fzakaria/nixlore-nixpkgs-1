From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Wed, 18 Dec 2024 15:53:06 +0000
Message-ID: <354184.rc1890469034@nixpkgs.nixlore.dev>
In-Reply-To: <354184.patch.27f710f85937@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev> <354184.patch.27f710f85937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#discussion_r1890469034
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "Recaf";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-aVOVfrACawYc9VlBZ6+IHiCDGPOsVLdAvwQHdByZ584=";
> +  };
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  mvnHash = "sha256-MPPZXQilmMaj8n5SXP7fG1Q95pH5Ydu7jU+KRS9beO8=";

```suggestion
  mvnHash = "sha256-QwkUgTF/a0ZY2RN8fvlVBsMECo9ijUCRB7nuW7zIt/Y=";
```
on x64 Linux.
