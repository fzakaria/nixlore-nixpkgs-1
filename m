From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Fri, 01 Dec 2023 19:19:15 +0000
Message-ID: <270250.rc1412487329@nixpkgs.nixlore.dev>
In-Reply-To: <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1412487329
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  mesonFlags = [
> +    (lib.mesonOption "profile" "default")
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/nokyan/resources/releases/tag/${finalAttrs.version}";
> +    description = "Resources shows CPU, GPU, Network and Memory utilization graphs and currently active processes";

Descriptions should not be self-referent.

The GitHub summary is good enough

```suggestion
    description = "Monitor your system resources and processes";
```
