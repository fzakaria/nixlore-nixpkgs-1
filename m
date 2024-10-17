From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Thu, 17 Oct 2024 21:22:24 +0000
Message-ID: <349312.rc1805448213@nixpkgs.nixlore.dev>
In-Reply-To: <349312.patch.a06ca42c14d0@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.patch.a06ca42c14d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1805448213
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "test_multipolygon_with_offset"
> +    "test_multipolygon_with_offset_nonempty_inner_lists"
> +    "test_interleaved_multipolygon_with_offset"
> +    "test_readpyogrio_table_gpkg"
> +    "test_geometry_type_basic"
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
