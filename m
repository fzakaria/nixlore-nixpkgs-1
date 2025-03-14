From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.onnx2pytorch: init at 0.5.1
Date: Fri, 14 Mar 2025 01:59:36 +0000
Message-ID: <336354.rc1994555388@nixpkgs.nixlore.dev>
In-Reply-To: <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
References: <336354@nixpkgs.nixlore.dev> <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336354#discussion_r1994555388
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx2pytorch/default.nix b/pkgs/development/python-modules/onnx2pytorch/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "onnx2pytorch";
> +  version = "0.4.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Talmaj";
> +    repo = "onnx2pytorch";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
