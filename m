From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at a9ba2f9249bdc5df69a1349122d1769e7e48c9e1
Date: Tue, 21 May 2024 18:35:14 +0000
Message-ID: <297221.rc1608782867@nixpkgs.nixlore.dev>
In-Reply-To: <297221.patch.548d43e7c2be@nixpkgs.nixlore.dev>
References: <297221@nixpkgs.nixlore.dev> <297221.patch.548d43e7c2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297221#discussion_r1608782867
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, buildGoModule, olm }:
> +
> +buildGoModule {
> +  pname = "mautrix-slack";
> +  version = "unstable-2024-03-19";

There is a new convention

```suggestion
  version = "0-unstable-2024-03-19";
```

and please reword the commit to use this version
