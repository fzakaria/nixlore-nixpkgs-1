From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: 0.4.0 -> 0.5.0
Date: Wed, 02 Oct 2024 14:13:00 +0000
Message-ID: <345426.rc1784608426@nixpkgs.nixlore.dev>
In-Reply-To: <345426.patch.e6a7bb6a863b@nixpkgs.nixlore.dev>
References: <345426@nixpkgs.nixlore.dev> <345426.patch.e6a7bb6a863b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345426#discussion_r1784608426
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -1,25 +1,26 @@
> [...]
>  
> -  vendorHash = "sha256-tPTWWvr+/8wWUnQcI4Ycco2OEgA2mDQt15OGCk/ZjrQ=";
> +  vendorHash = "sha256-HTE9vfjRmi5GpMue7lUfd0jmssPgSOljbfPbya4uGsc=";
>  
>    CGO_ENABLED = "0";
>  
> -  ldfags = [ "-s" "-w" ];
> +  ldfags = [ "-s" ];

```suggestion
  ldflags = [ "-s" ];
```
