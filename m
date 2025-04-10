From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Thu, 10 Apr 2025 10:30:34 +0000
Message-ID: <397183.rc2037038238@nixpkgs.nixlore.dev>
In-Reply-To: <397183.patch.a17269996591@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev> <397183.patch.a17269996591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#discussion_r2037038238
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  fetchFromGitHub,
> +  testers,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libhydrogen";
> +  version = "2024-04-06";

```suggestion
  version = "0-unstable-2025-04-07";
```
Since this commit is not a tagged release this should use the unstable naming scheme.
