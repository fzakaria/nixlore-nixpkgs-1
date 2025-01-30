From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Thu, 30 Jan 2025 21:17:49 +0000
Message-ID: <363371.rc1936309953@nixpkgs.nixlore.dev>
In-Reply-To: <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev> <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1936309953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-KEIvibGnQnIDMpmodWN2Az/ypc37ZyGvgVPC7voFmlA=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "datastruct" ];
> +
> +  # Add nativeCheckInputs = [ pytestCheckHook ]; once we update to v2.0.0 tag

```suggestion
  # Add nativeCheckInputs = [ pytestCheckHook ]; once we update to v2.0.0 tag and remove below line
  doCheck = false;
```
