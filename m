From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomarkdoc: init at 1.1.0
Date: Tue, 16 Jan 2024 01:12:36 +0000
Message-ID: <279440.rc1452834002@nixpkgs.nixlore.dev>
In-Reply-To: <279440.r1822391968@nixpkgs.nixlore.dev>
References: <279440@nixpkgs.nixlore.dev> <279440.r1822391968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279440#discussion_r1452834002
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomarkdoc/default.nix b/pkgs/development/tools/gomarkdoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      package = gomarkdoc;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Generate markdown documentation for Go (golang) code";
> +    homepage = "https://github.com/princjef/gomarkdoc";
> +

```suggestion
```
