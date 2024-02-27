From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spox: init at 0.10.2
Date: Tue, 27 Feb 2024 21:55:49 +0000
Message-ID: <289864.rc1505061982@nixpkgs.nixlore.dev>
In-Reply-To: <289864.r1904889050@nixpkgs.nixlore.dev>
References: <289864@nixpkgs.nixlore.dev> <289864.r1904889050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289864#discussion_r1505061982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spox/package.nix b/pkgs/by-name/sp/spox/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    numpy
> +    onnx
> +    packaging
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest

```suggestion
    pytestCheckHook
```
