From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: fix missing distutils
Date: Thu, 15 Aug 2024 14:59:56 +0000
Message-ID: <334601.rc1718531870@nixpkgs.nixlore.dev>
In-Reply-To: <334601.patch.28d06e49298d@nixpkgs.nixlore.dev>
References: <334601@nixpkgs.nixlore.dev> <334601.patch.28d06e49298d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334601#discussion_r1718531870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
> @@ -4,7 +4,7 @@
>    electron,
>    fetchFromGitHub,
>    buildPackages,
> -  python3,
> +  python311,

```suggestion
  python3,
```
