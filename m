From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stop-words: init at 2018.7.23
Date: Tue, 07 Jan 2025 11:14:07 +0000
Message-ID: <366134.rc1905300327@nixpkgs.nixlore.dev>
In-Reply-To: <366134.patch.beb04c41e11a@nixpkgs.nixlore.dev>
References: <366134@nixpkgs.nixlore.dev> <366134.patch.beb04c41e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366134#discussion_r1905300327
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stop-words/default.nix b/pkgs/development/python-modules/stop-words/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-bfOtX13ml9qkN+REXIbHNgTmvBON0NwPrFVmSqTmsD4=";
> +  };
> +
> +  build-system = [ setuptools ];
> +

```suggestion
  nativeCheckInputs = [ unittestCheckHook ];
```
To run the tests.
