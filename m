From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] codelldb: init at 1.10.0
Date: Tue, 03 Sep 2024 21:31:03 +0000
Message-ID: <337849.rc1742714818@nixpkgs.nixlore.dev>
In-Reply-To: <337849.patch.3a9c7f56fcb0@nixpkgs.nixlore.dev>
References: <337849@nixpkgs.nixlore.dev> <337849.patch.3a9c7f56fcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337849#discussion_r1742714818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codelldb/default.nix b/pkgs/by-name/co/codelldb/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "";
> +  };
> +in
> +pkgs.stdenv.mkDerivation {
> +  pname = "codelldb";
> +  version = "1.10.0";
> +
> +  nativeBuildInputs = [ pkgs.unzip ];

```suggestion
  nativeBuildInputs = [ unzip ];
```
