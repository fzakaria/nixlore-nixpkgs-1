From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] libcapsule: init at 0.20240806.0; libglcapsule: init; libGL: point to libglcapsule and make supporting changes
Date: Sat, 22 Mar 2025 16:05:38 +0000
Message-ID: <337995.rc2008804662@nixpkgs.nixlore.dev>
In-Reply-To: <337995.patch.4acf1d010901@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev> <337995.patch.4acf1d010901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995#discussion_r2008804662
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcapsule/package.nix b/pkgs/by-name/li/libcapsule/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "libcapsule";
> +  version = "0.20240806.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.collabora.com";
> +    owner = "vivek";
> +    repo = "libcapsule";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
