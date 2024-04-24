From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: fix version format
Date: Wed, 24 Apr 2024 02:04:48 +0000
Message-ID: <306317.rc1577138455@nixpkgs.nixlore.dev>
In-Reply-To: <306317.patch.40f4f42d22e2@nixpkgs.nixlore.dev>
References: <306317@nixpkgs.nixlore.dev> <306317.patch.40f4f42d22e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306317#discussion_r1577138455
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
> @@ -24,7 +24,7 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
> +  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=v${version}" ];

```suggestion
  ldflags = [ "-s" "-w" ];
```
