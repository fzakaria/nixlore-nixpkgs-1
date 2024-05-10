From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add wrmilling as maintainer
Date: Fri, 10 May 2024 20:41:05 +0000
Message-ID: <310671.rc1597213285@nixpkgs.nixlore.dev>
In-Reply-To: <310671.patch.2bfd759d2db7@nixpkgs.nixlore.dev>
References: <310671@nixpkgs.nixlore.dev> <310671.patch.2bfd759d2db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310671#discussion_r1597213285
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -91,7 +91,7 @@ let
>      description = "A lightweight Kubernetes distribution";
>      license = licenses.asl20;
>      homepage = "https://k3s.io";
> -    maintainers = with maintainers; [ euank mic92 superherointj yajo ];
> +    maintainers = with maintainers; [ euank mic92 superherointj yajo wrmilling ];

```suggestion
    maintainers = with maintainers; [ euank mic92 superherointj wrmilling yajo ];
```
