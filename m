From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.3.1 -> 4.3.3
Date: Mon, 14 Oct 2024 19:14:06 +0000
Message-ID: <348576.rc1799971236@nixpkgs.nixlore.dev>
In-Reply-To: <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
References: <348576@nixpkgs.nixlore.dev> <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348576#discussion_r1799971236
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -1,89 +1,172 @@
> [...]
> +      version = "4.3.3";
> +      pname = "irods-icommands";
> +
> +      src = fetchFromGitHub {
> +        owner = "irods";
> +        repo = "irods_client_icommands";
> +        rev = finalAttrs.version;
> +        sha256 = "sha256-cc0V6BztJk3njobWt27VeJNmQUXyH6aBJkvYIDFEzWY=";

```suggestion
        hash = "sha256-cc0V6BztJk3njobWt27VeJNmQUXyH6aBJkvYIDFEzWY=";
```
