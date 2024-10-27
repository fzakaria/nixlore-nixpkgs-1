From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:46:57 +0000
Message-ID: <289760.rc1818025391@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.05e0cbaf383f@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.05e0cbaf383f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818025391
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    };
> +  };
> +
> +  meta =
> +    common.meta
> +    // {
> +      description = ''
> +        Self-hosted bookmark manager that is designed be to be minimal, fast, and easy to set up using Docker.

```suggestion
        Self-hosted bookmark manager that is designed be to be minimal and fast
```
