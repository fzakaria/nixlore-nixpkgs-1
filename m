From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corestore: init at 7.1.0
Date: Mon, 12 May 2025 16:14:38 +0000
Message-ID: <403881.rc2085024698@nixpkgs.nixlore.dev>
In-Reply-To: <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
References: <403881@nixpkgs.nixlore.dev> <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403881#discussion_r2085024698
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corestore/package.nix b/pkgs/by-name/co/corestore/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-lbbjYWJah1A2/ySBTI2Mg78dRjLyt/TJ5rhqBPxWOps=";
> +  };
> +
> +  npmDepsHash = "sha256-3WfcomAOE+u/ZIn5M+sP/GkxArXx5IRFzf0IG4ykaiU=";
> +
> +  dontNpmBuild = true;
> +  makeCacheWritable = true;

The derivation seems to build fine without this

```suggestion
```
