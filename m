From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 20:43:56 +0000
Message-ID: <315196.rc1621408616@nixpkgs.nixlore.dev>
In-Reply-To: <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev> <315196.patch.71ecb99a5a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#discussion_r1621408616
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "supergfxctl-plasmoid";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "jhyub";
> +    repo = pname;
> +    rev = "v2.0.0";
> +    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";

```suggestion
    hash = "sha256-m3NmbFD9tqqCyiQgMVRNtlCZy7q+rMCsWgtds1QdOrE=";
```

SRI hash preferred
