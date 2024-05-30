From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oo7: init at 0.3.2
Date: Thu, 30 May 2024 07:34:18 +0000
Message-ID: <289851.rc1620145435@nixpkgs.nixlore.dev>
In-Reply-To: <289851.patch.0057cce7a901@nixpkgs.nixlore.dev>
References: <289851@nixpkgs.nixlore.dev> <289851.patch.0057cce7a901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289851#discussion_r1620145435
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, openssl

```suggestion
, openssl
, testers
, oo7
```
