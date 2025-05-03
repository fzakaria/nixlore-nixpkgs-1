From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corestore: init at 7.1.0
Date: Sat, 03 May 2025 11:09:45 +0000
Message-ID: <403881.rc2072374173@nixpkgs.nixlore.dev>
In-Reply-To: <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
References: <403881@nixpkgs.nixlore.dev> <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403881#discussion_r2072374173
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corestore/package.nix b/pkgs/by-name/co/corestore/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "corestore";
> +  version = "7.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "holepunchto";
> +    repo = "corestore";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-lbbjYWJah1A2/ySBTI2Mg78dRjLyt/TJ5rhqBPxWOps=";

```suggestion
    hash = "sha256-lbbjYWJah1A2/ySBTI2Mg78dRjLyt/TJ5rhqBPxWOps=";
```
