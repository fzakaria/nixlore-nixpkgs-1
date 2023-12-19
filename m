From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 19 Dec 2023 23:10:35 +0000
Message-ID: <275438.rc1432024158@nixpkgs.nixlore.dev>
In-Reply-To: <275438.patch.f1166a3501bf@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.patch.f1166a3501bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1432024158
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
> @@ -1,39 +1,69 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-C3nFOv/zxvAoz6WZ0RAZffzEbxIx/XrGabO4QPxrik8=";
> +  # src = fetchPypi {
> +  #   inherit pname version;
> +  #   hash = "sha256-C3nFOv/zxvAoz6WZ0RAZffzEbxIx/XrGabO4QPxrik8=";
> +  # };

```suggestion
```
