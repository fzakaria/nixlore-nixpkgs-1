From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Mon, 06 Jan 2025 10:26:08 +0000
Message-ID: <357556.rc1903977067@nixpkgs.nixlore.dev>
In-Reply-To: <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1903977067
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2cdn/package.nix b/pkgs/by-name/js/json2cdn/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "json2cdn";
> +    tag = finalAttrs.version;
> +    hash = "sha256-pHmzeZHZyr3FyfkXwrdPk+lcHQKH6t4pnDD9ImMgSV8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gradle_8
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```

Nitpick. There's a small bit of overhead with the script based (default) `makeWrapper`
