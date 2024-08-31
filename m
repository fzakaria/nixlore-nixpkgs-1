From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 31 Aug 2024 03:32:42 +0000
Message-ID: <334750.rc1739594296@nixpkgs.nixlore.dev>
In-Reply-To: <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1739594296
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  SystemConfiguration,

```suggestion
  darwin
```
