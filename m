From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Tue, 12 Mar 2024 16:45:38 +0000
Message-ID: <291176.rc1521807077@nixpkgs.nixlore.dev>
In-Reply-To: <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.patch.a457d05aaa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1521807077
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lastversion/package.nix b/pkgs/by-name/la/lastversion/package.nix
> @@ -0,0 +1,4 @@
> +{ lib
> +, python3Packages
> +}:
> +with python3Packages; toPythonApplication lastversion

```suggestion
{ python3Packages }:

with python3Packages; 
toPythonApplication lastversion
```

We don't like unused parameters.
