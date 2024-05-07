From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litmusctl: init at 1.5.0
Date: Tue, 07 May 2024 14:54:50 +0000
Message-ID: <309817.rc1592633839@nixpkgs.nixlore.dev>
In-Reply-To: <309817.patch.d1220b4f2912@nixpkgs.nixlore.dev>
References: <309817@nixpkgs.nixlore.dev> <309817.patch.d1220b4f2912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309817#discussion_r1592633839
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litmusctl/package.nix b/pkgs/by-name/li/litmusctl/package.nix
> @@ -0,0 +1,44 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, kubectl
> +, lib
> +,

```suggestion
```
