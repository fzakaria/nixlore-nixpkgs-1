From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 15 Mar 2025 01:31:55 +0000
Message-ID: <372911.rc1996490317@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1996490317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  vendorHash = "sha256-9GRAlgng+yq7q0VQz374jIOCjeDIIDD631BglM/FsQQ=";
> +
> +  preBuild = ''
> +    # This is the go generate is ran in the upstream builder, but we have to run the components seperately for things to work.
> +    # go generate ./...
> +    # Hopefully at some point this is no longer necessary
> +

```suggestion
  # This is the go generate is ran in the upstream builder, but we have to run the components seperately for things to work.
  preBuild = ''
```
