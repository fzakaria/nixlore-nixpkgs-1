From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Sat, 04 Jan 2025 08:28:46 +0000
Message-ID: <370574.rc1902825043@nixpkgs.nixlore.dev>
In-Reply-To: <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev> <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#discussion_r1902825043
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "TheEvilSkeleton";
> +    repo = "Refine";
> +    tag = version;
> +    hash = "sha256-NmfsogXkJicZj/cE9HFz91ERD9fxOGKoBV4h68KIE+g=";
> +  };
> +

```suggestion

  strictDeps = true;

```
Since we're dealing with native and potentially cross versions of packages at once
