From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 22 May 2025 22:09:42 +0000
Message-ID: <402019.rc2103465061@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2103465061
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap/package.nix b/pkgs/by-name/mc/mcap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  sourceRoot = "source/cpp";
> +
> +  # Skip the build phase entirely
> +  dontBuild = true;
> +
> +  # Skip the configure phase
> +  dontConfigure = true;

This feels like the wrong order

```suggestion
  # Skip the configure phase
  dontConfigure = true;

  # Skip the build phase entirely
  dontBuild = true;
```
