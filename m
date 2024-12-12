From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] redwax-tool: 0.9.1 -> 0.9.7
Date: Thu, 12 Dec 2024 21:25:43 +0000
Message-ID: <360341.rc1882907043@nixpkgs.nixlore.dev>
In-Reply-To: <360341.patch.ac0c78129e95@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev> <360341.patch.ac0c78129e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341#discussion_r1882907043
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
> @@ -1,19 +1,19 @@
>  { lib, stdenv, fetchsvn
>  , autoreconfHook, pkg-config, txt2man, which
> -, openssl, apr, aprutil
> +, openssl, nss, p11-kit, libical, ldns, libunbound, apr, aprutil

```suggestion
, openssl, nss, p11-kit, libical, ldns, unbound, apr, aprutil
```
