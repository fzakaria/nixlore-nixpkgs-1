From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package s3scanner
Date: Fri, 05 Jan 2024 18:14:28 +0000
Message-ID: <278867.rc1443210063@nixpkgs.nixlore.dev>
In-Reply-To: <278867.patch.2208511ab5f3@nixpkgs.nixlore.dev>
References: <278867@nixpkgs.nixlore.dev> <278867.patch.2208511ab5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278867#discussion_r1443210063
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3scanner/package.nix b/pkgs/by-name/s3/s3scanner/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-f1r5ubH7iLKuuEhs4MPNY779FjyASW1xOXtMtXvF/CY=";
> +  };
> +
> +  ldflags = [ "-s -w" ];
> +
> +  vendorHash = "sha256-3Y1izt6xLg7aNJNqIEXROxR3IGAIIeptHlnoYEcuLew=";
> +
> +  doCheck = false;

```suggestion
  # Requires networking
  doCheck = false;
```
