From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Mon, 01 Jul 2024 04:10:16 +0000
Message-ID: <310138.rc1660427605@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.1a720b362b17@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.1a720b362b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1660427605
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  pname = "ultraleap-hand-tracking-control-panel";
> +  version = "3.4.1";
> +
> +  src = fetchurl {
> +    url = "https://repo.ultraleap.com/apt/pool/main/u/ultraleap-hand-tracking-control-panel/ultraleap-hand-tracking-control-panel_1125862.deb";
> +    hash = "sha256-Pli0ENEtzBQGvfo2nIf09b62Xt3gzML/QYXMwtrD+7Y=";
> +  };
> +

```suggestion

  strictDeps = true;

```
