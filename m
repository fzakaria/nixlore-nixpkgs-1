From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onionbalance: init at 0.2.3
Date: Fri, 28 Feb 2025 08:59:25 +0000
Message-ID: <379439.rc1975050640@nixpkgs.nixlore.dev>
In-Reply-To: <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev> <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439#discussion_r1975050640
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  };
> +
> +  onionbalance = python312Packages.buildPythonPackage rec {
> +    inherit src;
> +    pname = "onionbalance";
> +    version = "0.2.3";
> +    doCheck = false;
> +    format = "pyproject";

```suggestion
    doCheck = false;
    pyproject = true;
```
Please add a comment why tests are disabled
