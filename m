From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 18 Jan 2025 14:22:58 +0000
Message-ID: <365111.rc1921077387@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.d7bb9fc630c3@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.d7bb9fc630c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1921077387
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-deFx8NMbGLP51CdNvmZ25LQ5FLPBb1PB3QhGhIfTMfc=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
As mentioned already.
