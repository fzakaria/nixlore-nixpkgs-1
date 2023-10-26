From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:02:31 +0000
Message-ID: <263048.rc1372752687@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372752687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/floret/default.nix b/pkgs/development/python-modules/floret/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "floret";
> +  version = "0.10.4";
> +  pyproject = true;
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Z6GeP8r5Anh73PGOvfdaafcdLRl0T1D0LvJkMFuqiY0=";

```suggestion
    hash = "sha256-Z6GeP8r5Anh73PGOvfdaafcdLRl0T1D0LvJkMFuqiY0=";
```
