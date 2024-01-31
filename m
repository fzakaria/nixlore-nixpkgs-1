From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsda-doom: init at 0.27.5
Date: Wed, 31 Jan 2024 18:20:34 +0000
Message-ID: <275291.rc1473276095@nixpkgs.nixlore.dev>
In-Reply-To: <275291.patch.a2d1e1de38f0@nixpkgs.nixlore.dev>
References: <275291@nixpkgs.nixlore.dev> <275291.patch.a2d1e1de38f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275291#discussion_r1473276095
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  sourceRoot = "${src.name}/prboom2";
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +   buildInputs = [

```suggestion
  buildInputs = [
```
