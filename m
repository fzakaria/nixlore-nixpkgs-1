From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoink: init at 0.5.0
Date: Thu, 16 May 2024 05:03:39 +0000
Message-ID: <312119.rc1602622873@nixpkgs.nixlore.dev>
In-Reply-To: <312119.r2059603594@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev> <312119.r2059603594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119#discussion_r1602622873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/yoink/default.nix b/pkgs/applications/networking/p2p/yoink/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MrMarble";
> +    repo = "yoink";
> +    rev = "v${version}";
> +    hash = "sha256-9ftlAECywF4khH279h2qcSvKRDQX2I7GDQ7EYcEybL0=";
> +  };
> +
> +  vendorSha256 = "sha256-cnfh2D/k4JP9BNlI+6FVLBFyk5XMIYG/DotUdAZaY0Q=";

```suggestion
  vendorHash = "sha256-cnfh2D/k4JP9BNlI+6FVLBFyk5XMIYG/DotUdAZaY0Q=";  
```
